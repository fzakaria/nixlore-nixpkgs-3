From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_ppsspp:_1.1.0_=E2=86=92_1.3?=
Date: Fri, 24 Mar 2017 04:07:19 +0000
Message-ID: <23970.rc107831841@nixpkgs.nixlore.dev>
In-Reply-To: <23970.rc106567610@nixpkgs.nixlore.dev>
References: <23970@nixpkgs.nixlore.dev> <23970.rc106567610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23970#discussion_r107831841
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -14,9 +14,9 @@ stdenv.mkDerivation rec{
>  
>    src = fetchgit {
>      url = "https://github.com/hrydgard/ppsspp.git";
> -    rev = "8c8e5de89d52b8bcb968227d96cbf049d04d1241";
> +    rev = "6d0d36bf914a3f5373627a362d65facdcfbbfe5f";

Looks like I have to explicitly put "refs/tags/v$version". Is that expected? Has that changed recently?
