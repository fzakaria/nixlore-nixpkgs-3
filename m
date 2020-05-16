From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: enable cross-compilation
Date: Sat, 16 May 2020 08:43:27 +0000
Message-ID: <50935.c629610892@nixpkgs.nixlore.dev>
In-Reply-To: <50935@nixpkgs.nixlore.dev>
References: <50935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50935#issuecomment-629610892
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested:

1. `nix-build -A pkgsCross.aarch64-multiplatform-musl.lighttpd`
2. `nix-build -A pkgsCross.aarch64-multiplatform-musl.lighttpd`
3. `nix-build -A pkgsCross.raspberryPi.lighttpd`
4. `nix-build -A pkgsCross.armv7l-hf-multiplatform.lighttpd`

And none failed. I haven't tested usablity of any of these results but I still think it's not worth keeping this PR open so I'm closing as it's also ancient.
