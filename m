From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.2 -> 0.42.3
Date: Thu, 30 Aug 2018 22:40:59 +0000
Message-ID: <45824.c417490555@nixpkgs.nixlore.dev>
In-Reply-To: <45824@nixpkgs.nixlore.dev>
References: <45824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45824#issuecomment-417490555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45824&attempt_id=8e8c1e6a-e0c4-4ef2-b6db-4a03ec4690cc)

The following builds were skipped because they don't evaluate on x86_64-linux: libivykis

Partial log (click to expand)
```
Cannot nix-instantiate `libivykis' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
