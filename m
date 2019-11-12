From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Tue, 12 Nov 2019 18:11:36 +0000
Message-ID: <68616.rc345363388@nixpkgs.nixlore.dev>
In-Reply-To: <68616.rc324047948@nixpkgs.nixlore.dev>
References: <68616@nixpkgs.nixlore.dev> <68616.rc324047948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616#discussion_r345363388
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
> @@ -56,5 +71,10 @@ stdenv.mkDerivation {
>      '';
>      license = with licenses; [ gpl2 gpl3 ];
>      platforms = platforms.unix;
> +    maintainers = with maintainers; [ sikmir ];
> +    knownVulnerabilities = [

I don't encounter  `attribute name missing`. It's likely you were missing https://github.com/NixOS/nixpkgs/commit/cd5b8620bb66b2ea2fbece2191dc97d065ffa720, in your fork.
