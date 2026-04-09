From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix error in writeNginxConfig
Date: Thu, 09 Apr 2026 22:24:36 +0000
Message-ID: <59181.rc3060985581@nixpkgs.nixlore.dev>
In-Reply-To: <59181.rc616469083@nixpkgs.nixlore.dev>
References: <59181@nixpkgs.nixlore.dev> <59181.rc616469083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59181#discussion_r3060985581
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -178,13 +178,20 @@ rec {
>    writeJSBin = name:
>      writeJS "/bin/${name}";
>  
> +  awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''

Please send a PR.
