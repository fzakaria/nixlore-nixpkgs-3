From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add useOzone and 'chromiumOzone' variant
Date: Mon, 30 Sep 2019 17:34:31 +0000
Message-ID: <61008.c536667328@nixpkgs.nixlore.dev>
In-Reply-To: <61008@nixpkgs.nixlore.dev>
References: <61008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61008#issuecomment-536667328
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while evaluating 'callPackageWith' at /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/lib/customisation.nix:108:35, called from /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/pkgs/top-level/all-packages.nix:17701:14:
while evaluating 'makeOverridable' at /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/lib/customisation.nix:67:24, called from /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/lib/customisation.nix:112:8:
attribute 'useVaapi' at /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/pkgs/applications/networking/browsers/chromium/default.nix:39:14 already defined at /home/zimbatm/.cache/nix-review/pr-61008/nixpkgs/pkgs/applications/networking/browsers/chromium/default.nix:39:14
```
