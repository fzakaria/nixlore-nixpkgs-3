From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Fri, 08 Feb 2019 15:07:05 +0000
Message-ID: <55425.c461832408@nixpkgs.nixlore.dev>
In-Reply-To: <55425@nixpkgs.nixlore.dev>
References: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425#issuecomment-461832408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably best then to move the tests into a separate derivation and use `requiredSystemFeatures` in that one.

Anyway, this is a Nix issue, not Nixpkgs, so closing.
