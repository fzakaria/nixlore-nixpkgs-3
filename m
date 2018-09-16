From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 18:01:11 +0000
Message-ID: <46753.rc217922690@nixpkgs.nixlore.dev>
In-Reply-To: <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r217922690
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "openspin-unstable-${version}";

Since you're calling it "openspin" in top level, I would prefer to lose to "unstable" part her
