From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Fri, 24 Aug 2018 15:00:50 +0000
Message-ID: <45580.rc212657735@nixpkgs.nixlore.dev>
In-Reply-To: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212657735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,106 @@
> +{ stdenv, fetchurl, unzip, bash, patchelf, stdenv_32bit, makeWrapper, gcc_multi }:
> +
> +let
> +	TCTS="https://tcts.fpms.ac.be/synthesis/mbrola";

Could you use coding style more consistent with the rest of nixpkgs? Namely:

* Two space indentation (no tabs :cry:)
* A single space on each side of `=`
* No trailing spaces
* Files ending with single `\n` character: https://stackoverflow.com/questions/729692/why-should-text-files-end-with-a-newline
