From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Sat, 11 Feb 2017 10:14:13 +0000
Message-ID: <21636.c279134608@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#issuecomment-279134608
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tari enable the sandbox and try again :)

> Tested using sandboxing
(nix.useSandbox on NixOS,
or option build-use-sandbox in nix.conf
on non-NixOS)

Without the sandbox your machine has network access.
https://nixos.org/nix/manual/#conf-build-use-sandbox
The reason pip still fails is because we disable access to the PyPI index.
