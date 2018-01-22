From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-cffi: fix clang build
Date: Mon, 22 Jan 2018 19:09:48 +0000
Message-ID: <34158.r90590241@nixpkgs.nixlore.dev>
In-Reply-To: <34158@nixpkgs.nixlore.dev>
References: <34158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34158#pullrequestreview-90590241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_win32_calling_convention_3
  /private/tmp/nix-build-python3.6-cffi-1.11.4.drv-0/cffi-1.11.4/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc5b5e469x752fb969' might overwrite older definitions
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 1822 passed, 143 skipped, 4 xfailed, 194 warnings in 331.91 seconds ======
/nix/store/nnwyqpka2s54y7w5mma8c383ghfxgfpx-python3.6-cffi-1.11.4
/nix/store/ich6qlkwc000xsg1ss1i05c8f0fdl9ly-python2.7-cffi-1.11.4
```
