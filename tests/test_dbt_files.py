"""No dbt anonymous id in the repo, and no usage events from readers' runs."""

import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_no_dbt_user_id_tracked():
    tracked = subprocess.run(["git", "ls-files", "pipeline/.user.yml", ".user.yml"],
                             cwd=ROOT, capture_output=True, text=True).stdout
    assert tracked == ""


def test_dbt_usage_stats_off():
    assert "DBT_SEND_ANONYMOUS_USAGE_STATS=false" in (ROOT / "run.sh").read_text()
