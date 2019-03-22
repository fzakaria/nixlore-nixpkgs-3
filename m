From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hfsevents fails to build on darwin
Date: Fri, 22 Mar 2019 20:54:29 +0000
Message-ID: <58028.c475779347@nixpkgs.nixlore.dev>
In-Reply-To: <58028@nixpkgs.nixlore.dev>
References: <58028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58028#issuecomment-475779347
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this again with travis with nixpkgs pinned to this commit, but it still fails for some reason, any ideas?

```
trying https://github.com/NixOS/nixpkgs/archive/ce5504bc7492269538a7ba4d3c78a39d43684878.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   155    0   155    0     0    679      0 --:--:-- --:--:-- --:--:--   679
100 15.6M    0 15.6M    0     0  6091k      0 --:--:--  0:00:02 --:--:-- 7589k
unpacking source archive /private/tmp/nix-build-source.drv-0/ce5504bc7492269538a7ba4d3c78a39d43684878.tar.gz
error: Package ‘hfsevents-0.1.6’ in /nix/store/ggjhzgrr4p6wxr6srqvh8fd6lsq37g8c-source/pkgs/development/haskell-modules/hackage-packages.nix:111221 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.
```
