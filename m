From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing anything in `pkgs.pkgsMusl` causes hours-long build.
Date: Sun, 01 Mar 2020 20:43:15 +0000
Message-ID: <81137.c593143096@nixpkgs.nixlore.dev>
In-Reply-To: <81137@nixpkgs.nixlore.dev>
References: <81137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81137#issuecomment-593143096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For master the stdenv is built, however, channels are not gated on the results
https://hydra.nixos.org/jobset/nixpkgs/cross-trunk
