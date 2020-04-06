From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Mon, 06 Apr 2020 19:19:39 +0000
Message-ID: <84430.rc404330255@nixpkgs.nixlore.dev>
In-Reply-To: <84430.patch.78ad7b1a3fb1@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev> <84430.patch.78ad7b1a3fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#discussion_r404330255
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -55,7 +55,7 @@ in mkDerivation {
>        --set-rpath "${rpath}" \
>        $out/lib/protonmail-bridge
>  
> -    substituteInPlace $out/share/applications/ProtonMail_Bridge.desktop \
> +    substituteInPlace $out/share/applications/protonmail_bridge.desktop \

`s/protonmail_bridge/protonmail-bridge/`
