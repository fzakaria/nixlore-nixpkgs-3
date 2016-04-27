From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation: native derivations and `stdenv.cross`
Date: Wed, 27 Apr 2016 17:06:15 +0000
Message-ID: <14965.c215150097@nixpkgs.nixlore.dev>
In-Reply-To: <14965@nixpkgs.nixlore.dev>
References: <14965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14965#issuecomment-215150097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I already added a proper phase for computing the build-time deps in https://github.com/Ericson2314/nixpkgs/blob/cross/pkgs/stdenv/cross/default.nix, which means proper substitution of the stdenv. It's just a matter of combining your `cross.nix` with that, and things should work perfectly. I'll take a stab at it now.
