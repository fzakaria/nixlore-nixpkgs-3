From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Wed, 28 Sep 2016 07:46:04 +0000
Message-ID: <17988.c250095734@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-250095734
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, these still segfault. Are these being cross-built by x86_64? in `stdenv/linux/make-bootstrap-tools-cross.nix`? I will have a look and see if I can fix it.

The ones at http://nixos-arm.dezgeg.me/bootstrap/armv5tel/ work.
