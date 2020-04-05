From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lua-mode: Fix hash
Date: Sun, 05 Apr 2020 15:54:24 +0000
Message-ID: <84277.c609438351@nixpkgs.nixlore.dev>
In-Reply-To: <84277@nixpkgs.nixlore.dev>
References: <84277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84277#issuecomment-609438351
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs 1 more round of fixing after https://github.com/immerrr/lua-mode/pull/166, as it is wrong again :) 

```
trying https://github.com/immerrr/lua-mode/archive/d15bdb18b56f47749aaa2369f1c780525d2eaeec.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   158  100   158    0     0    483      0 --:--:-- --:--:-- --:--:--   481
100 36568    0 36568    0     0  46882      0 --:--:-- --:--:-- --:--:-- 46882
unpacking source archive /build/d15bdb18b56f47749aaa2369f1c780525d2eaeec.tar.gz
hash mismatch in fixed-output derivation '/nix/store/7058a2qgkp3pclbg7a28xmdacy5vsva8-source':
  wanted: sha256:0gs4ixvvnsfiyh0mn7zb9wylqmlf5yl7l96h4n5jhyl78jpyimxm
  got:    sha256:0x1gry716xqszvyb6g7nrwp7izm0zimym55pcahp78gi79agyzk6
```
(Or a re-run to upgrade to a newer lua-mode version w/ the fix?)
