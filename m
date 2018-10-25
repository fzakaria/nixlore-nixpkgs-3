From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 18:25:16 +0000
Message-ID: <48927.rc228284701@nixpkgs.nixlore.dev>
In-Reply-To: <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r228284701
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, stdenvAdapters, fetchFromGitHub, libbsd, pkgconfig }:

`stdenvAdapters` appears to be unused.
