From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsel: 1.11.0 -> 1.12.1
Date: Wed, 30 Dec 2026 07:15:29 +0000
Message-ID: <567692.c8213336237@nixpkgs.nixlore.dev>
In-Reply-To: <567692@nixpkgs.nixlore.dev>
References: <567692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567692#issuecomment-8213336237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567692`
Commit: `9f44e1cd2d54b11afca76062fcaa417560fd2e32`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- cewler
- krr
- hindsight-api-slim
- prefect (python314Packages.prefect)
- python314Packages.scrapy
- python314Packages.swh-scheduler
- swh

  ✅ 58 packages built:

- csvs-to-sqlite
- gruut (python314Packages.gruut)
- home-assistant-cli
- humblebundle-downloader
- aws-sam-cli
- cai
- headroom
- hydrus
- parsedmarc (python314Packages.parsedmarc)
- python314Packages.aio-georss-client
- komikku
- plann
- python314Packages.dateparser
- lacus
- python314Packages.htmldate
- python314Packages.itemloaders
- python314Packages.aio-georss-gdacs
- python314Packages.georss-ign-sismologia-client
- python314Packages.lookyloo-models
- python314Packages.parsel
- python314Packages.playwrightcapture
- python314Packages.maya
- python314Packages.prometheus-api-client
- python314Packages.llm-fragments-site-text
- python314Packages.asf-search
- python314Packages.pylacus
- python314Packages.prometrix
- python314Packages.pylookyloo
- python314Packages.lacuscore
- python314Packages.python-binance
- python314Packages.trafilatura
- python314Packages.secure
- python314Packages.renault-api
- python314Packages.wikitextprocessor
- python314Packages.wiktextract
- python315Packages.dateparser
- python315Packages.itemloaders
- python315Packages.georss-ign-sismologia-client
- python315Packages.htmldate
- python315Packages.parsel
- python315Packages.prometheus-api-client
- python315Packages.maya
- python314Packages.wktutils
- python315Packages.prometrix
- python315Packages.secure
- paperless-ngx
- python315Packages.lookyloo-models
- python315Packages.pylacus
- python315Packages.trafilatura
- python315Packages.pylookyloo
- timetagger_cli
- python315Packages.wikitextprocessor
- undertime
- tests.home-assistant-components.renault
- tests.home-assistant-components.gdacs
- tests.home-assistant-components.ign_sismologia
- tts
- weblate

---

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.9.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/prefect-3.9.5...OK
Repacking wheel as ./prefect-3.9.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

python314Packages.scrapy
<pre>E               0: b&#x27;Spider closed (shutdown)&#x27;

/nix/store/s7xk83q60xgysxh0kykxha7hx2chl8pc-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
=============================== warnings summary ===============================
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
tests/test_downloader_handler_twisted_ftp.py:66
  /build/source/tests/test_downloader_handler_twisted_ftp.py:66: PytestWarning: fixture &#x27;dh&#x27; is wrapped by @staticmethod above @pytest.fixture; place @pytest.fixture above @staticmethod
    @staticmethod

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_selector.py::TestJMESPath::test_json_has_html - AssertionError: assert None == &#x27;&lt;div&gt;&lt;a&gt;a&lt;br&gt;b&lt;/a&gt;c&lt;/div&gt;&lt;div&gt;&lt;a&gt;d&lt;/a&gt;e&lt;b&gt;f...
FAILED tests/test_crawler_subprocess.py::TestCrawlerProcessSubprocess::test_shutdown_graceful_no_stop - pexpect.exceptions.TIMEOUT: &lt;pexpect.popen_spawn.PopenSpawn object at 0x7ff...
= 2 failed, 3719 passed, 445 skipped, 19 xfailed, 8 warnings in 165.41s (0:02:45) =</pre>
