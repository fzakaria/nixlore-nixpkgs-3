From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: 6.5.1 -> 6.5.2
Date: Wed, 15 Aug 2018 12:02:12 +0000
Message-ID: <45062.c413177244@nixpkgs.nixlore.dev>
In-Reply-To: <45062@nixpkgs.nixlore.dev>
References: <45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45062#issuecomment-413177244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45062&attempt_id=e6be3c9d-7b10-4c4e-895e-36fda3b579f1)

The following builds were skipped because they don't evaluate on x86_64-darwin: python2Packages.tumbor, python3Packages.tumbor

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.tumbor' because:
error: attribute 'tumbor' in selection path 'python2Packages.tumbor' not found

Cannot nix-instantiate `python3Packages.tumbor' because:
error: attribute 'tumbor' in selection path 'python3Packages.tumbor' not found

```
