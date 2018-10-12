From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss: 0.3 -> 0.4 refactor move to python-modules
Date: Fri, 12 Oct 2018 22:04:56 +0000
Message-ID: <48163.c429475618@nixpkgs.nixlore.dev>
In-Reply-To: <48163@nixpkgs.nixlore.dev>
References: <48163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48163#issuecomment-429475618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48163&attempt_id=4ae1ec7f-2b21-410b-9823-e42d6c43fbe0)

Attempted: python27Packages.tinycss, python36Packages.tinycss, python36Packages.pygal

Partial log (click to expand)
```
=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=================== 4414 passed, 1 warnings in 80.96 seconds ===================
pytestcachePhase
/nix/store/s27rvbw8f0lsxr7g3p0cnyv3997rvgia-python2.7-tinycss-0.4
/nix/store/iygz0m00yb6mlz8nvgxpqsd7kmk1rms7-python3.6-tinycss-0.4
/nix/store/5nc30skjjr9h6sxv4ixajvx69i88dc56-python3.6-pygal-2.3.1
```
