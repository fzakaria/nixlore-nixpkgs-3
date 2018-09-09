From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem: tarballs.nixos.org is too helpful
Date: Sun, 09 Sep 2018 19:31:09 +0000
Message-ID: <46432.c419739099@nixpkgs.nixlore.dev>
In-Reply-To: <46432@nixpkgs.nixlore.dev>
References: <46432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46432#issuecomment-419739099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the racket(-minimal) expression should be changed to avoid this; I added a comment at least: d0413d1ac95.

IIRC we've had some discussions around suggestions like including the basename in the hash computation, but anything like this is rather hard to make happen, as compatibility is quite a headache and it would have slight down-sides as well.

I don't think a similar change would happen in close future, and it would belong to https://github.com/nixos/nix  (but certainly feel free to continue some discussion in this thread)
