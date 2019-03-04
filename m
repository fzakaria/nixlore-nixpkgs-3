From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-screenshot-tool: fix conceal text
Date: Mon, 04 Mar 2019 18:34:23 +0000
Message-ID: <56552.rc262187679@nixpkgs.nixlore.dev>
In-Reply-To: <56552.patch.86f4badc7d69@nixpkgs.nixlore.dev>
References: <56552@nixpkgs.nixlore.dev> <56552.patch.86f4badc7d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56552#discussion_r262187679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/artwork/elementary-redacted-script/default.nix b/pkgs/desktops/pantheon/artwork/elementary-redacted-script/default.nix
> @@ -11,16 +11,23 @@ stdenv.mkDerivation rec {
> [...]
>      cp -a redacted/*.ttf $out/share/fonts/truetype/redacted-elementary
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "Redacted Script Font for elementary";
> -    homepage = https://github.com/elementary/fonts;
> +    description = "Font for concealing text";
> +    homepage = https://github.com/elementary/fonts/redacted;

404
