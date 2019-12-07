From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 68.2.2 -> 68.3.0 [High security fixes]
Date: Sat, 07 Dec 2019 09:38:00 +0000
Message-ID: <74973.rc355111892@nixpkgs.nixlore.dev>
In-Reply-To: <74973.rc355111598@nixpkgs.nixlore.dev>
References: <74973@nixpkgs.nixlore.dev> <74973.rc355111598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74973#discussion_r355111892
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -53,7 +53,7 @@ in stdenv.mkDerivation rec {
>      # Remove buildconfig.html to prevent a dependency on clang etc.
>      ./no-buildconfig.patch
>    ]
> -  ++ lib.optional (lib.versionOlder version "69")
> +  ++ lib.optional (lib.versionOlder version "68.3.0")

Removed the patch.
