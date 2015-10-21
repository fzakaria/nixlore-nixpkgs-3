From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.basiciw: init at 0.2.2
Date: Wed, 21 Oct 2015 20:04:18 +0000
Message-ID: <10521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10521
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested through nix-shell:

``` bash
$ nix-shell -p python3Packages.basiciw -I nixpkgs=~/nixpkgs/
[nix-shell:~/nixpkgs]$ python3 -c 'import basiciw; print(basiciw.iwinfo("wlp6s0"))'
{'iface': 'wlp6s0', 'quality': {'quality_max': 70, 'quality_info': 0, 'quality': 49}, 'freq': 2437000000.0, 'essid': 'Mgts_71'}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10521
base-commit: b5653d6cf1414955f720d158752238048f593ef5
