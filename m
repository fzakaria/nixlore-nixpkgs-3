From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.2.8 -> 4.3.1
Date: Thu, 30 Aug 2018 19:26:52 +0000
Message-ID: <45804.c417438664@nixpkgs.nixlore.dev>
In-Reply-To: <45804@nixpkgs.nixlore.dev>
References: <45804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45804#issuecomment-417438664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45804&attempt_id=5fd7af37-164f-45b3-9b70-883989048a82)

The following builds were skipped because they don't evaluate on x86_64-linux: pulseeffects

Partial log (click to expand)
```
Cannot nix-instantiate `pulseeffects' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
