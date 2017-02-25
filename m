From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsyncthingtray: 0.5.5rc2 -> 0.5.7
Date: Sat, 25 Feb 2017 09:18:22 +0000
Message-ID: <23154.rc103075205@nixpkgs.nixlore.dev>
In-Reply-To: <23154.patch.9b3516670357@nixpkgs.nixlore.dev>
References: <23154@nixpkgs.nixlore.dev> <23154.patch.9b3516670357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23154#discussion_r103075205
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qsyncthingtray/default.nix b/pkgs/applications/misc/qsyncthingtray/default.nix
> @@ -3,14 +3,14 @@
>  , qmakeHook }:
>  
>  stdenv.mkDerivation rec {
> -  version = "0.5.5rc2";
> +  version = "0.5.7;

You're missing an ```"```
