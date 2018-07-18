From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 12:45:22 +0000
Message-ID: <43719.c405917708@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-405917708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=c13677f5-9fca-41ec-ac8b-45a30c467383)

The following builds were skipped because they don't evaluate on x86_64-linux: npth

Partial log (click to expand)
```
Cannot nix-instantiate `npth' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
