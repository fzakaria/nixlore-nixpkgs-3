From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khronos: init at 1.0.5
Date: Fri, 28 Feb 2020 14:14:10 +0000
Message-ID: <80555.rc385716936@nixpkgs.nixlore.dev>
In-Reply-To: <80555.rc382954417@nixpkgs.nixlore.dev>
References: <80555@nixpkgs.nixlore.dev> <80555.rc382954417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80555#discussion_r385716936
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19922,6 +19922,8 @@ in
>      ffmpeg = ffmpeg_2;
>    };
>  
> +  khronos = callPackage ../applications/misc/khronos { };

Sounds good
