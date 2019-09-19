From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: adopt, upd {descriptions, to qt5}, add features
Date: Thu, 19 Sep 2019 11:46:28 +0000
Message-ID: <69061.rc326129781@nixpkgs.nixlore.dev>
In-Reply-To: <69061.rc325990938@nixpkgs.nixlore.dev>
References: <69061@nixpkgs.nixlore.dev> <69061.rc325990938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69061#discussion_r326129781
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djview/default.nix b/pkgs/applications/graphics/djview/default.nix
> @@ -13,18 +13,47 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ Anton-Latukha ];
> +    longDescription = ''
> +      The portable DjVu viewer (Qt5) and browser (nsdejavu) plugin.
> +
> +      Djview highlights:
> +        - entirely based on the public DjVulibre api.
> +        - entirely written in portable Qt4/Qt5.

Gathered info from several sources, composed, redacted, written some myself. I perceive question of docs as better to have long `longDescription`, then having a lack of description.

Removed mention of Qt4.
Done.
