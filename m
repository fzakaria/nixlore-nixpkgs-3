From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 18.03 -> 18.08
Date: Wed, 08 Aug 2018 19:37:55 +0000
Message-ID: <44746.c411526676@nixpkgs.nixlore.dev>
In-Reply-To: <44746@nixpkgs.nixlore.dev>
References: <44746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44746#issuecomment-411526676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44746&attempt_id=3b0df75d-4a2c-430b-8ab4-dd674c3c10b0)

The following builds were skipped because they don't evaluate on x86_64-linux: mpc-qt

Partial log (click to expand)
```
Cannot nix-instantiate `mpc-qt' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
