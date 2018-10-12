From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss: 0.3 -> 0.4 refactor move to python-modules
Date: Fri, 12 Oct 2018 22:11:09 +0000
Message-ID: <48163.c429476847@nixpkgs.nixlore.dev>
In-Reply-To: <48163@nixpkgs.nixlore.dev>
References: <48163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48163#issuecomment-429476847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48163&attempt_id=2ac4bae0-68cb-41f6-82cf-6ff893a08c39)

Attempted: python27Packages.tinycss, python36Packages.tinycss, python36Packages.pygal

Partial log (click to expand)
```
=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: https://docs.pytest.org/en/latest/warnings.html
================== 4414 passed, 1 warnings in 385.84 seconds ===================
pytestcachePhase
/nix/store/6pdyc9r9xn4x3pw1xv4s0gyv4i9v7pw4-python2.7-tinycss-0.4
/nix/store/djh0rdshg4ac6rzhbfwqvq3mamnifpwy-python3.6-tinycss-0.4
/nix/store/fi699n216cd9hncfxnw1pljwsbs090jp-python3.6-pygal-2.3.1
```
