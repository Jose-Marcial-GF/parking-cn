import unittest

from src.parking.app import app

class QuoteTest(unittest.TestCase):
    def test_hourly_rate(self):
        response = app.test_client().get("/quote?hours=2")
        self.assertEqual(response.status_code, second=200)
        self.assertEqual(response.json, second={"price":400})