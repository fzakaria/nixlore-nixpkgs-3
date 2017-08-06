From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 06 Aug 2017 16:07:38 +0000
Message-ID: <26805.c320516015@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-320516015
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is this the requested meta-issue on cross-compilation?

Imho my issue #27934 fits in the case of cross-build-compilers, because i try to build linux binaries (host = target = x86_64-linux) on darwin (build). The use case comprises of building the binaries of a e.g. development project and put them in a docker image through `dockerTools.buildImage`. Thus, developers on a mac can use the same `default.nix` for their nix-shell as well as for building their images for production.

In resume, which are the remaining cross-build-compilers issues and how can we can we collaborate on these?
