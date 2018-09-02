From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Sun, 02 Sep 2018 01:18:24 +0000
Message-ID: <44347.c417898161@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-417898161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44347&attempt_id=bcf1b8b3-4ceb-48bc-b60e-3b66b3896074)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.tests.networking.scripted.vlan

Partial log (click to expand)
```
Cannot nix-instantiate `tests.tests.networking.scripted.vlan' because:
error: attribute 'tests' in selection path 'tests.tests.networking.scripted.vlan' not found

```
