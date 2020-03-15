From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.4.0 -> 4.5.0
Date: Sun, 15 Mar 2020 18:36:07 +0000
Message-ID: <82196.rc392700232@nixpkgs.nixlore.dev>
In-Reply-To: <82196.rc390070960@nixpkgs.nixlore.dev>
References: <82196@nixpkgs.nixlore.dev> <82196.rc390070960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82196#discussion_r392700232
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -2,20 +2,20 @@
> [...]
> +  version = "4.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "Cura";
> -    rev = "v${version}";
> -    sha256 = "131n36qhdfky584wr3zv73ckjjprwaqb5fih8yln2syf8b7ziwlz";
> +    rev = "${version}";

Done.
