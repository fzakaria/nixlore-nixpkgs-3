From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoman: init at 3.4.0
Date: Fri, 24 Aug 2018 22:35:03 +0000
Message-ID: <45570.c415899926@nixpkgs.nixlore.dev>
In-Reply-To: <45570@nixpkgs.nixlore.dev>
References: <45570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45570#issuecomment-415899926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45570&attempt_id=605b353a-9a14-4177-90f9-8f7448ea73ce)

Attempted: todoman

Partial log (click to expand)
```
TOTAL                       1155      0   100%


=============================== warnings summary ===============================
tests/test_cli.py::test_sorting_fields
  hypothesis_temporary_module_46495eb1e3b15c65874278296d46e4552d3ba8a2:335: HypothesisDeprecationWarning: Test took 291.92ms to run. In future the default deadline setting will be 200ms, which will make this an error. You can set deadline to an explicit value of e.g. 300 to turn tests slower than this into an error, or you can set it to None to disable this check entirely.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
======== 167 passed, 5 skipped, 3 xfailed, 1 warnings in 91.57 seconds =========
/nix/store/d7as322lqp2csp0nr1990lldzg4k4id7-todoman-3.4.0
```
