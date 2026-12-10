import pytest

from analytics import (
    align_series,
    calculate_base_100,
    calculate_period_gain,
    calculate_period_return,
    calculate_relative_performance,
)


def test_align_series_keeps_common_dates_in_order():
    first = {"date": "2026-09-01"}
    second = {"date": "2026-09-02"}
    third = {"date": "2026-09-03"}
    assert align_series([third, second, first], [second, first]) == (
        [first, second],
        [first, second],
    )


def test_period_return_matches_known_percentage():
    assert calculate_period_return([{"close": 80}, {"close": 90}]) == pytest.approx(12.5)


def test_base_100_with_one_observation():
    prices = [{"date": "2026-09-01", "ticker": "AAPL", "close": 250}]
    assert calculate_base_100(prices) == [{"date": "2026-09-01", "ticker": "AAPL", "value": 100.0}]


def test_period_return_rejects_zero_starting_close():
    with pytest.raises(ZeroDivisionError):
        calculate_period_return([{"close": 0}, {"close": 10}])


def test_relative_performance_is_in_percentage_points():
    assert calculate_relative_performance(6.48, 2.15) == pytest.approx(4.33)


def test_period_gain_returns_the_absolute_change():
    assert calculate_period_gain([{"close": 80}, {"close": 90}]) == 10


def test_period_gain_rejects_empty_prices():
    with pytest.raises(ValueError, match="At least one price is required"):
        calculate_period_gain([])
