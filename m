From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Wed, 14 Mar 2018 19:55:53 +0000
Message-ID: <36606.rc174590964@nixpkgs.nixlore.dev>
In-Reply-To: <36606.patch.22eeed806b8b@nixpkgs.nixlore.dev>
References: <36606@nixpkgs.nixlore.dev> <36606.patch.22eeed806b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36606#discussion_r174590964
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/default.nix b/pkgs/development/libraries/libdwarf/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl, libelf }:
>  
>  let
> -  version = "20170709";

Only the version changes, not the hash; is that intentional?
