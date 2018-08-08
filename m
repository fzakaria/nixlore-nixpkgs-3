From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.1.0 -> 5.1.1
Date: Wed, 08 Aug 2018 18:35:04 +0000
Message-ID: <44730.c411508136@nixpkgs.nixlore.dev>
In-Reply-To: <44730@nixpkgs.nixlore.dev>
References: <44730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44730#issuecomment-411508136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44730&attempt_id=666e26f8-45a0-47df-8600-17ed2e4fcdaa)

The following builds were skipped because they don't evaluate on x86_64-linux: pacman

Partial log (click to expand)
```
Cannot nix-instantiate `pacman' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
