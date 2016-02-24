From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3pystatus: 3.33 -> 3.34
Date: Wed, 24 Feb 2016 20:07:37 +0000
Message-ID: <13431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13431
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): x86_64 linux.
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

``` bash
[23:02] igor@igor-pc nixpkgs (i3pystatus) $ nix-shell --pure -I nixpkgs=/home/igor/nixpkgs/ -p python3Packages.i3pystatus

[nix-shell:~/nixpkgs]$ i3pystatus
{"version": 1, "click_events": true}
[
[{"urgent": false, "name": "i3pystatus.clock.Clock", "instance": "139924714783296", "full_text": "Wed 24 Feb 23:04:15", "markup": "none"}]
,[{"urgent": false, "name": "i3pystatus.clock.Clock", "instance": "139924714783296", "full_text": "Wed 24 Feb 23:04:16", "markup": "none"}]
,[{"urgent": false, "name": "i3pystatus.clock.Clock", "instance": "139924714783296", "full_text": "Wed 24 Feb 23:04:17", "markup": "none"}]
,[{"urgent": false, "name": "i3pystatus.clock.Clock", "instance": "139924714783296", "full_text": "Wed 24 Feb 23:04:18", "markup": "none"}]
^C
[nix-shell:~/nixpkgs]$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13431
base-commit: 1b4b7d53c1f49839f8fb62acf4a8d59b4813d800
