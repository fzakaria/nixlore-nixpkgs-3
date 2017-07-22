From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox: init at 1.20170611
Date: Sat, 22 Jul 2017 08:44:50 +0000
Message-ID: <27559.rc128892860@nixpkgs.nixlore.dev>
In-Reply-To: <27559.patch.a6bcc158cf08@nixpkgs.nixlore.dev>
References: <27559@nixpkgs.nixlore.dev> <27559.patch.a6bcc158cf08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27559#discussion_r128892860
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/blackbox/default.nix b/pkgs/applications/version-management/blackbox/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "v1.20170611";

Beware the `v`
