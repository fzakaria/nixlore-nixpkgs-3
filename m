From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-terminal: 3.0.0 -> 3.0.3
Date: Fri, 31 Aug 2018 19:24:45 +0000
Message-ID: <45879.c417766285@nixpkgs.nixlore.dev>
In-Reply-To: <45879@nixpkgs.nixlore.dev>
References: <45879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45879#issuecomment-417766285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45879&attempt_id=67f8a655-fcd3-48e5-a440-a08d7ad31cc4)

The following builds were skipped because they don't evaluate on x86_64-linux: deepin-terminal

Partial log (click to expand)
```
Cannot nix-instantiate `deepin-terminal' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
