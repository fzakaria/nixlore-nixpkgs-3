From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.20 -> 3.1.23
Date: Fri, 31 Aug 2018 06:04:20 +0000
Message-ID: <45847.c417561337@nixpkgs.nixlore.dev>
In-Reply-To: <45847@nixpkgs.nixlore.dev>
References: <45847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45847#issuecomment-417561337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45847&attempt_id=86628e02-5f5b-4444-8e3a-48f71445b145)

The following builds were skipped because they don't evaluate on x86_64-linux: at

Partial log (click to expand)
```
Cannot nix-instantiate `at' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
