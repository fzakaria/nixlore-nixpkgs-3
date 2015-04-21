From: "robinbb" <robinbb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nix-env -qP' returns numbers instead of package attr names
Date: Tue, 21 Apr 2015 15:10:11 +0000
Message-ID: <7497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7497
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` shell
$ nix-env -qP
8   bash-4.3-p33
17  cabal-install-1.22.0.0
20  cabal2nix-1.73
24  cacert-20140715
9   coreutils-8.23
11  curl-7.40.0
27  darcs-2.8.5
22  dash-0.5.8
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7497
