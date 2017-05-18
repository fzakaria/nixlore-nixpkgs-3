From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:28:25 +0000
Message-ID: <25610.rc117177013@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117042431@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117042431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117177013
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,80 @@
> [...]
> +        default = true;
> +        description = ''
> +          Whether to create the mount point directory at startup time.
> +        '';
> +      };
> +
> +      package = mkOption {
> +        type = types.package;

Cool, I'll strip the option out :+1:
