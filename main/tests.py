from django.test import TestCase
from django.urls import reverse


class HomePageTest(TestCase):

    def test_home_page_status_code(self):
        response = self.client.get("/")
        self.assertEqual(response.status_code, 200)

    def test_home_page_uses_correct_template(self):
        response = self.client.get(reverse("home"))
        self.assertTemplateUsed(response, "main/home.html")

    def teste_home_page_contains_expected_content(self):
        response = self.client.get("/")
        self.assertContains(response, "Django + Docker")
