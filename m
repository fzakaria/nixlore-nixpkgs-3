From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 09:17:40 +0000
Message-ID: <27094.rc125426803@nixpkgs.nixlore.dev>
In-Reply-To: <27094.rc125402588@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.rc125402588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125426803
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -1,85 +1,82 @@
>  { stdenv, pythonPackages }:
>  
> -let
> -  buildbot-pkg = pythonPackages.buildPythonPackage rec {
> +# NOTE: buildbot plugins available as wheels

No, they just don't follow their own documentation: https://github.com/buildbot/buildbot/issues/3409.
