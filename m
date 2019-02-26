From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Tue, 26 Feb 2019 09:01:09 +0000
Message-ID: <56401.rc260184012@nixpkgs.nixlore.dev>
In-Reply-To: <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r260184012
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hackertyper/default.nix b/pkgs/tools/misc/hackertyper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/hackertyper -v
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A rewrite of hackertyper.net";

Missing homepage, probably link to github unless they have another website linked somewhere
