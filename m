From: "kisonecat" <kisonecat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hashcash: init at 1.22
Date: Tue, 08 Jan 2019 02:11:09 +0000
Message-ID: <52075.rc245859194@nixpkgs.nixlore.dev>
In-Reply-To: <52075.rc245836317@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev> <52075.rc245836317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075#discussion_r245859194
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hashcash-${version}";

I didn't know this.  Thanks!
