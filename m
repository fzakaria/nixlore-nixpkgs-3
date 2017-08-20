From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: Use `configurePlatforms` to control --build, --host, and --target
Date: Sun, 20 Aug 2017 05:23:51 +0000
Message-ID: <28391.c323564469@nixpkgs.nixlore.dev>
In-Reply-To: <28391@nixpkgs.nixlore.dev>
References: <28391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28391#issuecomment-323564469
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I threw `nix-build -A stdenv` for this on `armv7l-linux` to try it out.

Though the same question as with binutils remain, what's the concrete benefit of passing these flags when not cross compiling?
