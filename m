From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 1.13.1 -> 17.03.0-ce
Date: Tue, 14 Mar 2017 14:56:43 +0000
Message-ID: <23872.rc105931350@nixpkgs.nixlore.dev>
In-Reply-To: <23872.rc105811689@nixpkgs.nixlore.dev>
References: <23872@nixpkgs.nixlore.dev> <23872.rc105811689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23872#discussion_r105931350
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -11,14 +11,14 @@ with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "docker-${version}";
> -  version = "1.13.1";
> -  rev = "092cba3"; # should match the version commit
> +  version = "17.03.0-ce";
> +  rev = "60ccb22"; # should match the version commit

It's used [here](https://github.com/NixOS/nixpkgs/pull/23872/files#diff-7eb1506cdd2e993fea63f74a11fbc75bL83) but yeah the commit I put could have been better 😅
