From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 3.0beta2 -> 4.0
Date: Sat, 24 Mar 2018 19:34:32 +0000
Message-ID: <37686.rc176917884@nixpkgs.nixlore.dev>
In-Reply-To: <37686.patch.a252f83fdbc5@nixpkgs.nixlore.dev>
References: <37686@nixpkgs.nixlore.dev> <37686.patch.a252f83fdbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37686#discussion_r176917884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swiften/default.nix b/pkgs/development/libraries/swiften/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, python, fetchurl, openssl, boost }:
>  stdenv.mkDerivation rec {
>    name    = "swiften-${version}";
> -  version = "3.0beta2";

is it a programming language, is it a chat protocol library, who knows?
@kiliankoe
