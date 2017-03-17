From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marathonctl: init at 2017-03-06
Date: Fri, 17 Mar 2017 22:08:01 +0000
Message-ID: <23995.rc106754793@nixpkgs.nixlore.dev>
In-Reply-To: <23995.rc106754442@nixpkgs.nixlore.dev>
References: <23995@nixpkgs.nixlore.dev> <23995.rc106754442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23995#discussion_r106754793
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/marathonctl/default.nix b/pkgs/tools/virtualization/marathonctl/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "marathonctl-${version}";

They don't have any stable releases anyway, but will fix it.
