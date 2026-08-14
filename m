From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 14 Aug 2026 04:14:31 +0000
Message-ID: <506145.c5289385498@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#issuecomment-5289385498
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814041431.iTwasqvReC7ys_jzkiuoif5Fx40-Gsn98MJ8cIYke_c@z>

```
         > ERROR tests/test_config.py::test_conf_file_overrides_defaults[toml] - SystemExit: 1
         > ERROR tests/test_config.py::test_conf_file_overrides_defaults[yaml] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overrides_defaults[json] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overrides_defaults[ini] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overrides_defaults[xml] - AssertionError
         > ERROR tests/test_config.py::test_auto_envvar_conf[toml] - AssertionError
         > ERROR tests/test_config.py::test_auto_envvar_conf[yaml] - AssertionError
         > ERROR tests/test_config.py::test_auto_envvar_conf[json] - AssertionError
         > ERROR tests/test_config.py::test_auto_envvar_conf[ini] - AssertionError
         > ERROR tests/test_config.py::test_auto_envvar_conf[xml] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overridden_by_cli_param[toml] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overridden_by_cli_param[yaml] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overridden_by_cli_param[json] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overridden_by_cli_param[ini] - AssertionError
         > ERROR tests/test_config.py::test_conf_file_overridden_by_cli_param[xml] - AssertionError
         > ERROR tests/test_config.py::test_conf_metadata[toml] - AssertionError
         > ERROR tests/test_config.py::test_conf_metadata[yaml] - AssertionError
         > ERROR tests/test_config.py::test_conf_metadata[json] - AssertionError
         > ERROR tests/test_config.py::test_conf_metadata[ini] - AssertionError
         > ERROR tests/test_config.py::test_conf_metadata[xml] - AssertionError
         > = 3859 passed, 506 skipped, 3 deselected, 4 xfailed, 1282 warnings, 20 errors in 104.50s (0:01:44) =
         For full logs, run:
           nix log /nix/store/hx8ng7r9kp8adnan7z637cv3bzrimc78-python3.14-click-extra-8.6.2.drv
  error: Cannot build '/nix/store/2wf7ypcisc80ic8ajphqsc9d3m0a1x87-meta-package-manager-7.4.1.drv'.
```

Failing tests on darwin. Please inform the upstream.
