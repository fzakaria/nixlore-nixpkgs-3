From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix broken perl build due to impurity and glibc-locales build with arbitrary nix store path
Date: Mon, 25 Nov 2013 07:45:39 +0000
Message-ID: <1273.c29182617@nixpkgs.nixlore.dev>
In-Reply-To: <1273@nixpkgs.nixlore.dev>
References: <1273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1273#issuecomment-29182617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch does, and it has been in stdenv-updates for about 8 months :-) There are many good things in there and it seems to finally stabilize... I'm hopeful we can truly merge it within several weeks.

I push the second one to master, after verifying it builds and doesn't change stdenv.
