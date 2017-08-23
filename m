From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: fixes issue #28387
Date: Wed, 23 Aug 2017 12:45:28 +0000
Message-ID: <28441.rc134740511@nixpkgs.nixlore.dev>
In-Reply-To: <28441.rc134537393@nixpkgs.nixlore.dev>
References: <28441@nixpkgs.nixlore.dev> <28441.rc134537393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28441#discussion_r134740511
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
>        maintainers = [ maintainers.afldcr ];
>        platforms = platforms.unix;
>      };

comment added.
