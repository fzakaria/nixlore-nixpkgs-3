From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Wed, 31 Oct 2018 15:00:31 +0000
Message-ID: <49475.c434720810@nixpkgs.nixlore.dev>
In-Reply-To: <49475@nixpkgs.nixlore.dev>
References: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434720810
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Yeah maybe we should change it so `targetPackages = pkgs // { stdenv = fake };` in `pkgs/stdenv/booter.nix` instead.
