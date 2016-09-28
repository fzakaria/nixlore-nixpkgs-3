From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Wed, 28 Sep 2016 09:49:25 +0000
Message-ID: <17988.c250122278@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-250122278
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, both are cross-built with `nix-build -A stdenv/linux/make-bootstrap-tools-cross.nix -A armv5tel`.

Does manually running the standalone busybox binary from http://nixos-arm.dezgeg.me/bootstrap-2016-08-28-1409bc/armv5tel/busybox crash as well? If so, I could look at the core dump produced by running that.
