From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Thu, 30 Aug 2018 23:27:32 +0000
Message-ID: <45795.c417500050@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417500050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=554e7889-c298-444c-8bee-d5800dfbd9cf)

The following builds were skipped because they don't evaluate on x86_64-linux: sway, way-cooler

Partial log (click to expand)
```
Cannot nix-instantiate `sway' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

Cannot nix-instantiate `way-cooler' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
