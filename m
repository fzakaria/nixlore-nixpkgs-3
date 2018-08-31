From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.system_preferences: 1.1.0 -> 1.2.0
Date: Fri, 31 Aug 2018 01:12:22 +0000
Message-ID: <45832.c417517577@nixpkgs.nixlore.dev>
In-Reply-To: <45832@nixpkgs.nixlore.dev>
References: <45832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45832#issuecomment-417517577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45832&attempt_id=42d7ffe7-4d55-463f-9d52-c7e0b972e517)

The following builds were skipped because they don't evaluate on x86_64-linux: gnustep.system_preferences

Partial log (click to expand)
```
Cannot nix-instantiate `gnustep.system_preferences' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
