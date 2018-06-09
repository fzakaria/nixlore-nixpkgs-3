From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa: setup mirrors for src downloads
Date: Sat, 09 Jun 2018 16:45:45 +0000
Message-ID: <41761.rc194233173@nixpkgs.nixlore.dev>
In-Reply-To: <41761.patch.9a8f281e4d7a@nixpkgs.nixlore.dev>
References: <41761@nixpkgs.nixlore.dev> <41761.patch.9a8f281e4d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41761#discussion_r194233173
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-firmware/default.nix
> @@ -28,7 +25,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    homepage = http://www.alsa-project.org/main/index.php/Main_Page;
> +    homepage = http://www.alsa-project.org/;

Just making this one consistent with all the other alsa-project homepage meta attributes.
