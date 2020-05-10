From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP arduino core upgrade.
Date: Sun, 10 May 2020 10:40:36 +0000
Message-ID: <87479.rc422625393@nixpkgs.nixlore.dev>
In-Reply-To: <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev> <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479#discussion_r422625393
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/downloads.nix b/pkgs/development/arduino/arduino-core/downloads.nix
> @@ -69,28 +69,28 @@
>      sha256 = "1dflfrg38f0312nxn6wkkgq1ql4hx3y9kplalix6mkqmzwrdvna4";
>    };
>    "build/Mouse-1.0.1.zip" = fetchurl {
> -    url = "https://github.com/arduino-libraries/Mouse/archive/1.0.1.zip";
> +    url = "https://github.com/arduino- libraries/Mouse/archive/1.0.1.zip";

Remove the space you added by accident
