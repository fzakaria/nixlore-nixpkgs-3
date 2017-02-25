From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ir.lv2: 1.2.2 -> 1.2.3
Date: Sat, 25 Feb 2017 23:12:09 +0000
Message-ID: <23178.rc103091040@nixpkgs.nixlore.dev>
In-Reply-To: <23178.patch.53dea6910b49@nixpkgs.nixlore.dev>
References: <23178@nixpkgs.nixlore.dev> <23178.patch.53dea6910b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23178#discussion_r103091040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    name = "ir.lv2-${version}";
> -  version = "1.2.2";
> +  version = "1.2.3";
>  
>    src = fetchurl {
> -    url = "http://factorial.hu/system/files/${name}.tar.gz";
> -    sha256 = "17a6h2mv9xv41jpbx6bdakkngin4kqzh2v67l4076ddq609k5a7v";
> +    url = "https://github.com/tomszilagyi/ir.lv2/archive/${version}.tar.gz";

`fetchFromGitHub` is the preferred option here.
