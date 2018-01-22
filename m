From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-cffi: fix clang build
Date: Mon, 22 Jan 2018 19:28:36 +0000
Message-ID: <34158.r90596359@nixpkgs.nixlore.dev>
In-Reply-To: <34158@nixpkgs.nixlore.dev>
References: <34158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34158#pullrequestreview-90596359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_gc_size_arg
  /tmp/nix-build-python3.6-cffi-1.11.4.drv-0/cffi-1.11.4/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa155022ax7f1150e2' might overwrite older definitions
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 1876 passed, 89 skipped, 4 xfailed, 202 warnings in 200.96 seconds ======
/nix/store/q4hx38x4fkbgj3ick114mflicyh25q48-python3.6-cffi-1.11.4
/nix/store/ibgvw4nhlvc0kpd88b789qbynhnjym5z-python2.7-cffi-1.11.4
```
