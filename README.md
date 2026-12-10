# MarketPulse · G07 Nantais

MarketPulse is the ESILV A4 Python, Git and Linux project that compares Apple Inc. (AAPL) with the S&P 500 (SP500). The terminal and Dash dashboard use the same snapshot to show both period returns, their difference in percentage points, and the base-100 comparison.

| Market setting | Value |
| --- | --- |
| Instrument | AAPL · Apple Inc. |
| Benchmark | SP500 · S&P 500 |
| Lookback | 1 month |
| Interval | Daily |
| Provider stage | Bloomberg · `APPROVED_SAMPLE` |

The release reads the [approved classroom sample](data/sample/bloomberg_reference_sample.json). Its illustrative observations cover September 2026. Both application commands work with these local data and require no Bloomberg account or market-data connection. Internet access is needed to clone the repository and install dependencies.

## Install from a clean checkout

Use Git and Python 3.13 with pip.

```bash
git clone https://github.com/batj1509-cloud/esilv-marketpulse-g07-nantais.git
cd esilv-marketpulse-g07-nantais
```

On macOS or Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

On Windows PowerShell:

```powershell
py -3.13 -m venv .venv
```

If PowerShell cannot find `py`, check that `python --version` reports Python 3.13, then run:

```powershell
python -m venv .venv
```

Activate the environment after creating it:

```powershell
.\.venv\Scripts\Activate.ps1
```

From the repository root with the environment activated:

```bash
python -m pip install -r requirements.txt
python src/main.py
python src/dashboard.py
```

Open [the local dashboard](http://127.0.0.1:8050/) in a browser while the Dash command is running. Stop it with Ctrl+C.

## Project and evidence

- [Team](TEAM.md) and [contribution workflow](CONTRIBUTING.md)
- [Guided labs](labs/README.md) and [TD12](labs/TD12_INTEGRATION_AND_RELEASE.md)
- [Shared application snapshot](labs/12_MARKETPULSE_APPLICATION_SNAPSHOT_CONTRACT.md)
- [Bloomberg field mapping](docs/BLOOMBERG_FIELD_MAPPING.md)
- [Checkpoint evidence](evidence/README.md). Checkpoint C belongs under `evidence/checkpoint-c/<github-username>/`.

## Continuous integration

GitHub Actions runs Ruff and then pytest on pull requests. Use the same checks from the repository root:

```bash
ruff check .
ruff format --check .
pytest -q
```

On `main`, the Release workflow reruns those checks and creates an annotated SemVer tag when the commits since the previous tag warrant a version change. Use Conventional Commit titles for squash merges (`feat:` for minor changes and `fix:` for patches).
