From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 22:32:00 +0000
Message-ID: <50586.c439731973@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439731973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=20476092-7821-4ec3-a98d-7d19dad60840)

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.btrees, python3Packages.btrees

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.btrees' because:
error: attribute 'btrees' in selection path 'python2Packages.btrees' not found

Cannot nix-instantiate `python3Packages.btrees' because:
error: attribute 'btrees' in selection path 'python3Packages.btrees' not found

```
