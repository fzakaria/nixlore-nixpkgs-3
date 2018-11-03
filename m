From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Sat, 03 Nov 2018 20:50:17 +0000
Message-ID: <49633.rc230567567@nixpkgs.nixlore.dev>
In-Reply-To: <49633.rc230560558@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.rc230560558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r230567567
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp * $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://pulumi.io/;
> +    description = "Pulumi is a cloud development platform that makes creating cloud programs easy and productive.";

there is
