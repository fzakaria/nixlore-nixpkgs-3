From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Thu, 11 Oct 2018 21:09:08 +0000
Message-ID: <48228.c429119374@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429119374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=7d415ce6-e908-439e-bbf4-5fe6797871c8)

Attempted: php71, php72

Partial log (click to expand)
```
|index d3f3cacd07..ddbf712ba2 100644
|--- a/configure.ac
|+++ b/configure.ac
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
3 out of 3 hunks ignored
builder for '/nix/store/2cskgks54ksapdpny4fnlj21p9i9c7ln-php-7.1.23.drv' failed with exit code 1
error: build of '/nix/store/2cskgks54ksapdpny4fnlj21p9i9c7ln-php-7.1.23.drv', '/nix/store/r5n5v66vprpqsmasw8qaq8z89271pjmr-php-7.2.8.drv' failed
```
