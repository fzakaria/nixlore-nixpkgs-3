From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarball job broken
Date: Sat, 03 Jan 2015 20:34:22 +0000
Message-ID: <5559.c68608532@nixpkgs.nixlore.dev>
In-Reply-To: <5559@nixpkgs.nixlore.dev>
References: <5559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5559#issuecomment-68608532
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another `stdenv.gcc` problem, or maybe `stdenv.gcc.binutils` in that case. Why did all those problems start appearing suddently?

See https://github.com/NixOS/nixpkgs/blob/12a19684c7796e52562843aa804d99d8bdae34c2/pkgs/development/compilers/rustc/head.nix#L71
