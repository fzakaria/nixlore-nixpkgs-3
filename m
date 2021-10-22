From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.gnu64.stdenv does not build
Date: Fri, 22 Oct 2021 08:27:09 +0000
Message-ID: <66288.c949402746@nixpkgs.nixlore.dev>
In-Reply-To: <66288@nixpkgs.nixlore.dev>
References: <66288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66288#issuecomment-949402746
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsCross.gnu64.stdenv builds on current nixos-unstable (34ad3ffe08adfca17fcb4e4a47bb5f3b113687be).

I believe the bintools target issue was fixed by https://github.com/NixOS/nixpkgs/pull/119625.

Cross-compilation in nixpkgs has gotten a lot of love in 2021 so I think you'll find things are working much better now :D
