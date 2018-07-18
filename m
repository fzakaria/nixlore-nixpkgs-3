From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: factor wrapper out into its own file
Date: Wed, 18 Jul 2018 12:25:01 +0000
Message-ID: <43691.c405912651@nixpkgs.nixlore.dev>
In-Reply-To: <43691@nixpkgs.nixlore.dev>
References: <43691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43691#issuecomment-405912651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43691&attempt_id=f179112b-829a-4f66-bab1-e76dabb233b2)

The following builds were skipped because they don't evaluate on x86_64-linux: termite

Partial log (click to expand)
```
Cannot nix-instantiate `termite' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
