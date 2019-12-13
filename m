From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.4.0 -> unstable-2020-01-05
Date: Fri, 13 Dec 2019 02:19:28 +0000
Message-ID: <75413.rc357459947@nixpkgs.nixlore.dev>
In-Reply-To: <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
References: <75413@nixpkgs.nixlore.dev> <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75413#discussion_r357459947
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20577,7 +20578,9 @@ in
>      ffmpeg = ffmpeg_2;
>    };
>  
> -  pcsx2 = pkgsi686Linux.callPackage ../misc/emulators/pcsx2 { };
> +  pcsx2 = pkgsi686Linux.callPackage ../misc/emulators/pcsx2 {

Does it still not support 64 bit?
