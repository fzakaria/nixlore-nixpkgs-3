From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ffmpeg: misc cleanups
Date: Tue, 13 Nov 2018 13:57:19 +0000
Message-ID: <50220.rc233046617@nixpkgs.nixlore.dev>
In-Reply-To: <50220.patch.c626c85dce94@nixpkgs.nixlore.dev>
References: <50220@nixpkgs.nixlore.dev> <50220.patch.c626c85dce94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50220#discussion_r233046617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9525,9 +9525,6 @@ with pkgs;
>    ffmpeg_0_10 = callPackage ../development/libraries/ffmpeg/0.10.nix {
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
> -  ffmpeg_1_2 = callPackage ../development/libraries/ffmpeg/1.2.nix {

Could you delete the file as well?
