From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_ppsspp:_1.1.0_=E2=86=92_1.3?=
Date: Fri, 17 Mar 2017 01:18:53 +0000
Message-ID: <23970.rc106567534@nixpkgs.nixlore.dev>
In-Reply-To: <23970.r27496381@nixpkgs.nixlore.dev>
References: <23970@nixpkgs.nixlore.dev> <23970.r27496381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23970#discussion_r106567534
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -14,9 +14,9 @@ stdenv.mkDerivation rec{
>  
>    src = fetchgit {

fetchFromGitHub is preferred over fetchgit
