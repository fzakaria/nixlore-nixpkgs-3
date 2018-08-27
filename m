From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Mon, 27 Aug 2018 09:01:03 +0000
Message-ID: <45560.rc212910588@nixpkgs.nixlore.dev>
In-Reply-To: <45560.rc212899293@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev> <45560.rc212899293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#discussion_r212910588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyaml/default.nix b/pkgs/development/libraries/libyaml/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchurl }:
>  let
>    # 0.2.1 broke the tests of pythonPackages.pyyaml 3.13

Well, yes, but first the issue needs to be solved :-)
