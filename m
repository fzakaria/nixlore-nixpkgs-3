From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:42:04 +0000
Message-ID: <48228.c429516206@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=c9d510ad-2ccf-452c-955e-e5d20aa88379)

Attempted: php72

Partial log (click to expand)
```
Hunk #2 FAILED at 69.
Hunk #3 FAILED at 80.
3 out of 3 hunks FAILED -- saving rejects to file Zend/configure.ac.rej
patching file configure.ac
Hunk #1 FAILED at 68.
Hunk #2 FAILED at 77.
Hunk #3 FAILED at 88.
3 out of 3 hunks FAILED -- saving rejects to file configure.ac.rej
builder for '/nix/store/7n0m1gbjagsi9mwzmyfariv91kf7lpxv-php-7.2.11.drv' failed with exit code 1
error: build of '/nix/store/7n0m1gbjagsi9mwzmyfariv91kf7lpxv-php-7.2.11.drv' failed
```
