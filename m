From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.22 -> 4.1.23
Date: Wed, 08 Aug 2018 18:58:01 +0000
Message-ID: <44737.c411515251@nixpkgs.nixlore.dev>
In-Reply-To: <44737@nixpkgs.nixlore.dev>
References: <44737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44737#issuecomment-411515251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44737&attempt_id=5354f23a-35f6-4cae-aa81-f2659c18e841)

The following builds were skipped because they don't evaluate on x86_64-linux: nsd

Partial log (click to expand)
```
Cannot nix-instantiate `nsd' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
