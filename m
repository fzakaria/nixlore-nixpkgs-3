From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 11 Mar 2018 20:15:08 +0000
Message-ID: <33057.c372145378@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-372145378
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this (https://github.com/NixOS/nixpkgs/pull/33057/commits/50148f06304ba1dce9130f9476a73fc2d955e10e in particular) seems to introduced some unfortunate `nix-env` behavior: https://github.com/NixOS/nix/issues/1963

Thoughts on how that might be remedied from either nixpkgs or Nix?  Thanks!
