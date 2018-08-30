From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2018.9 -> 1.2018.10
Date: Thu, 30 Aug 2018 19:10:47 +0000
Message-ID: <45802.c417433865@nixpkgs.nixlore.dev>
In-Reply-To: <45802@nixpkgs.nixlore.dev>
References: <45802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45802#issuecomment-417433865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45802&attempt_id=32f0d1c1-4a3f-4c1e-be49-8d654105b459)

The following builds were skipped because they don't evaluate on x86_64-linux: plantuml

Partial log (click to expand)
```
Cannot nix-instantiate `plantuml' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
