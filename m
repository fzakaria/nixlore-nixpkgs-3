From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 00:17:51 +0000
Message-ID: <85699.rc412578764@nixpkgs.nixlore.dev>
In-Reply-To: <85699.rc412538949@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.rc412538949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r412578764
X-GitHub-Login: romildo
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

Fixed.
