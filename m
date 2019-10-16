From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Wed, 16 Oct 2019 08:04:18 +0000
Message-ID: <68616.rc335329408@nixpkgs.nixlore.dev>
In-Reply-To: <68616.rc324047948@nixpkgs.nixlore.dev>
References: <68616@nixpkgs.nixlore.dev> <68616.rc324047948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616#discussion_r335329408
X-GitHub-Login: sikmir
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

@jonringer you can use `export NIXPKGS_ALLOW_INSECURE=1` instead of `permittedInsecurePackages`, it works for me.
