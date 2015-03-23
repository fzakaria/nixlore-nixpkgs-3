From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Mon, 23 Mar 2015 03:23:54 +0000
Message-ID: <6942.c84776364@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-84776364
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L172-L176 it seems that the choice to use the regular stdenv for libcxx[abi] was quite deliberate.
