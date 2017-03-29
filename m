From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udunits: 2.2.23 -> 2.2.24
Date: Wed, 29 Mar 2017 03:46:40 +0000
Message-ID: <24431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24431
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Source file not available anymore. A new one was released.

I tried to build r-updates packages set on [hydra](http://hydra.hydra.prunetwork.fr/build/47272/nixlog/24) and got:

~~~
Log of step 24 of build 47272 of job nixpkgs:r-updates:rPackages.ggraph.x86_64-linux
This is the build log of derivation /nix/store/5yqr7pba68c3rc8abyss63vp0yc4mm4k-udunits-2.2.23.tar.gz.drv. It was built on root@ocean.prunetwork.fr.

trying ftp://ftp.unidata.ucar.edu/pub/udunits/udunits-2.2.23.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (78) RETR response: 550
error: cannot download udunits-2.2.23.tar.gz from any mirror
builder for ‘/nix/store/5yqr7pba68c3rc8abyss63vp0yc4mm4k-udunits-2.2.23.tar.gz.drv’ failed with exit code 1
~~~

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @pSub
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24431
base-commit: da79d1f01f6bd70833543cab5308d2439c429f9e
