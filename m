From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-analyzer: Fix to be in sync with sqlite.
Date: Sat, 18 Jan 2020 01:25:06 +0000
Message-ID: <77508.rc368195632@nixpkgs.nixlore.dev>
In-Reply-To: <77508.rc365514233@nixpkgs.nixlore.dev>
References: <77508@nixpkgs.nixlore.dev> <77508.rc365514233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77508#discussion_r368195632
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/analyzer.nix b/pkgs/development/libraries/sqlite/analyzer.nix
> @@ -6,11 +6,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "sqlite-analyzer";
> -  version = "3.30.0";
> +  version = "3.30.1";
>  
>    src = assert version == sqlite.version; fetchurl {

@jpathy Do you want to do it as a followup PR, fixing this assertion failure first?
