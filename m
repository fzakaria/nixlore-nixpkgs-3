From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Fri, 06 Jul 2018 01:44:53 +0000
Message-ID: <43081.rc200531303@nixpkgs.nixlore.dev>
In-Reply-To: <43081.rc200467108@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.rc200467108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200531303
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchurl, unzip }:

They haven't tagged their releases, so I wouldn't know which git reference to use. I don't think we'd gain anything from compiling from source, either?
