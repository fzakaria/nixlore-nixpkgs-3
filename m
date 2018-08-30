From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pywatchman: 1.3.0 -> 1.4.1
Date: Thu, 30 Aug 2018 15:47:24 +0000
Message-ID: <45732.c417368004@nixpkgs.nixlore.dev>
In-Reply-To: <45732@nixpkgs.nixlore.dev>
References: <45732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45732#issuecomment-417368004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45732&attempt_id=216699f5-b8d2-4b8f-956a-c8ba34b4dfbd)

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.pywatchman, python3.pkgs.pywatchman

Partial log (click to expand)
```
Cannot nix-instantiate `python2.pkgs.pywatchman' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

Cannot nix-instantiate `python3.pkgs.pywatchman' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
