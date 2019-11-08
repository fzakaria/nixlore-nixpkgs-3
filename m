From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users:added users.allowLoginless option
Date: Fri, 08 Nov 2019 23:57:38 +0000
Message-ID: <73082.rc344410391@nixpkgs.nixlore.dev>
In-Reply-To: <73082.patch.b4307a1caf5f@nixpkgs.nixlore.dev>
References: <73082@nixpkgs.nixlore.dev> <73082.patch.b4307a1caf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73082#discussion_r344410391
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
> @@ -6,13 +6,13 @@
>  stdenv.mkDerivation rec {
>  
>    pname = "home-manager";
> -  version = "2019-10-23";
> +  version = "2019-10-29";

this probably isn't related, and should go in a separate PR ;-)
