From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss: 0.3 -> 0.4 refactor move to python-modules
Date: Fri, 12 Oct 2018 22:07:30 +0000
Message-ID: <48163.c429476107@nixpkgs.nixlore.dev>
In-Reply-To: <48163@nixpkgs.nixlore.dev>
References: <48163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48163#issuecomment-429476107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48163&attempt_id=3b3d9c18-f0e4-421e-9549-31b87711c5f5)

Attempted: python27Packages.tinycss, python36Packages.tinycss, python36Packages.pygal

Partial log (click to expand)
```
=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: https://docs.pytest.org/en/latest/warnings.html
================== 4414 passed, 1 warnings in 201.49 seconds ===================
pytestcachePhase
/nix/store/k0z941ws2g7dv11ys5p40wwv47l486kp-python2.7-tinycss-0.4
/nix/store/0jd687zm2cxli0q8xlanm5c842w50bjy-python3.6-tinycss-0.4
/nix/store/v74blydbls1raj7fj43sslsgxig33bvb-python3.6-pygal-2.3.1
```
