import os
import unittest
from unittest.mock import patch

os.environ.setdefault("SECRET_KEY", "test-secret")

from greengrowth_project.app import app
from greengrowth_project.controllers.user import profile as profile_controller


class ProfileEditTests(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()
        self.profile = {"user_id": 42, "foto_user": None}

    def _post_profile(self, tanggal_lahir):
        with self.client.session_transaction() as session:
            session["logged_in"] = True

        with (
            patch.object(profile_controller, "get_user_profile", return_value=self.profile),
            patch.object(profile_controller, "edit_profile_by_id") as save_profile,
        ):
            response = self.client.post(
                "/user/profile/42/edit",
                data={
                    "nama_user": "Test User",
                    "email_user": "test@example.com",
                    "gender": "",
                    "tanggal_lahir": tanggal_lahir,
                    "next": "/user/dashboard",
                },
            )

        return response, save_profile

    def test_blank_birth_date_is_saved_as_null(self):
        response, save_profile = self._post_profile("")

        self.assertEqual(response.status_code, 302)
        self.assertIsNone(save_profile.call_args.args[5])

    def test_birth_date_is_preserved(self):
        response, save_profile = self._post_profile("2000-01-02")

        self.assertEqual(response.status_code, 302)
        self.assertEqual(save_profile.call_args.args[5], "2000-01-02")


if __name__ == "__main__":
    unittest.main()
