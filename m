From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.1 -> 1.11.0
Date: Fri, 31 Aug 2018 06:22:28 +0000
Message-ID: <45848.c417564372@nixpkgs.nixlore.dev>
In-Reply-To: <45848@nixpkgs.nixlore.dev>
References: <45848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45848#issuecomment-417564372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45848&attempt_id=9313b2a2-1ce0-4800-b2fa-e64e30b8397b)

The following builds were skipped because they don't evaluate on x86_64-linux: augeas

Partial log (click to expand)
```
Cannot nix-instantiate `augeas' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
