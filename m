From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: 6.5.1 -> 6.5.2
Date: Wed, 15 Aug 2018 12:02:16 +0000
Message-ID: <45062.c413177255@nixpkgs.nixlore.dev>
In-Reply-To: <45062@nixpkgs.nixlore.dev>
References: <45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45062#issuecomment-413177255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45062&attempt_id=24f2ff12-3b93-4f04-b52c-1a182c825cf8)

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.tumbor, python3Packages.tumbor

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.tumbor' because:
error: attribute 'tumbor' in selection path 'python2Packages.tumbor' not found

Cannot nix-instantiate `python3Packages.tumbor' because:
error: attribute 'tumbor' in selection path 'python3Packages.tumbor' not found

```
