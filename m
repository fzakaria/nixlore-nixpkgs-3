From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manpages for clang/gcc
Date: Sun, 16 Feb 2020 21:05:19 +0000
Message-ID: <44531.c586752582@nixpkgs.nixlore.dev>
In-Reply-To: <44531@nixpkgs.nixlore.dev>
References: <44531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44531#issuecomment-586752582
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p stdenv.cc.man` works for gcc, but what about cmake and clang? (And other tools that normally doesn't have man pages)
