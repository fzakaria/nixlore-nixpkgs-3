From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvmaf: 1.3.15 -> 1.5.1
Date: Sat, 29 Feb 2020 19:25:36 +0000
Message-ID: <81386.rc386049810@nixpkgs.nixlore.dev>
In-Reply-To: <81386.patch.f1230a2ecadc@nixpkgs.nixlore.dev>
References: <81386@nixpkgs.nixlore.dev> <81386.patch.f1230a2ecadc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81386#discussion_r386049810
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11376,7 +11376,6 @@ in
>      frei0r = if stdenv.isDarwin then null else frei0r;
>      game-music-emu = if stdenv.isDarwin then null else game-music-emu;
>      libjack2 = if stdenv.isDarwin then null else libjack2;
> -    libvmaf = if stdenv.isDarwin then null else libvmaf;

Actually - if I remember correctly, this was needed to avoid build errors? Why remove it?
