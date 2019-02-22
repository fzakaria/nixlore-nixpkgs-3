From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Fri, 22 Feb 2019 09:25:30 +0000
Message-ID: <56184.rc259266545@nixpkgs.nixlore.dev>
In-Reply-To: <56184.patch.3e613384056f@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev> <56184.patch.3e613384056f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#discussion_r259266545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -95,6 +95,7 @@ in
>          PRETTY_NAME="NixOS ${cfg.version} (${cfg.codeName})"
>          LOGO="nix-snowflake"
>          HOME_URL="https://nixos.org/"
> +        DOCUMENTATION_URL="https://nixos.org/nixos/manual/index.html"

This is new in v240: https://github.com/systemd/systemd/blob/f2ccf8320ac5d121cc8f50622ae3c9af1d0bfea2/NEWS#L369
