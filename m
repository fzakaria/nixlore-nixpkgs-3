From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 22:36:06 +0000
Message-ID: <18015.c242868222@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242868222
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further examination suggests that `nixpkgs://nixos/modules/services/misc/nix-daemon.nix` (which is the one seemingly responsible for `nix.conf`) is the place to look further at.
