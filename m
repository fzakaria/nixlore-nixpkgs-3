From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phc-intel fails to build
Date: Tue, 15 Dec 2015 06:13:36 +0000
Message-ID: <11733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11733
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[phc-intel](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/phc-intel/default.nix) fails to build because the source is not found.
```
trying http://www.linux-phc.org/forum/download/file.php?id=167
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download phc-intel-pack-rev18.tar.bz2 from any mirror
<3>builder for ‘/...-phc-intel-pack-rev18.tar.bz2.drv’ failed with exit code 1
```
[Hydra logs](http://hydra.nixos.org/build/28546452/nixlog/10)

Upstream [archive page](http://www.linux-phc.org/forum/viewtopic.php?f=13&t=2)

cc maintainer @nckx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11733
