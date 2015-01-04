From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarball job broken
Date: Sun, 04 Jan 2015 12:00:15 +0000
Message-ID: <5559.c68630453@nixpkgs.nixlore.dev>
In-Reply-To: <5559@nixpkgs.nixlore.dev>
References: <5559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5559#issuecomment-68630453
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, I somehow linked to an older version of the file. This is indeed `${stdenv.cc}` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rustc/head.nix#L70).
