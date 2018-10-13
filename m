From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:39:07 +0000
Message-ID: <48228.c429516073@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=9dbd2c90-9180-4d32-bfa5-4d1df9bb28af)

Attempted: php71

The following builds were skipped because they don't evaluate on x86_64-darwin: 72

Partial log (click to expand)
```
|index b086e09f..e4a394ff 100644
|--- a/configure.ac
|+++ b/configure.ac
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
3 out of 3 hunks ignored
builder for '/nix/store/ldv6bww2j2mnccac0n17lyly14qv7915-php-7.1.23.drv' failed with exit code 1
error: build of '/nix/store/ldv6bww2j2mnccac0n17lyly14qv7915-php-7.1.23.drv' failed
```
