From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Tue, 21 Apr 2020 22:37:41 +0000
Message-ID: <85699.rc412538949@nixpkgs.nixlore.dev>
In-Reply-To: <85699.patch.c8d7d38feade@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.patch.c8d7d38feade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r412538949
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    install = mkEnableOption ''
> +      Whether to install a user service for the dropbox daemon. Once
> +      the service is started, the Dropbox desktop app is available.
> +
> +      The service must be manually started for each user with
> +      "systemctl --user start dropbox" or globally through
> +      <varname>services.emacs.enable</varname>.

I guess this is a copy-paste leftover, or since when does Dropbox use emacs as a backend? :D
