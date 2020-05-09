From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:01:53 +0000
Message-ID: <85463.rc422461547@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421687880@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421687880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422461547
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    inherit guile;
> +  };
> +
> +  meta = with lib; {
> +    description = "Functional package manager for installed software packages and versions";

Updated to something more sensical :)
