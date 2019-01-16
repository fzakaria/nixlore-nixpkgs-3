From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 16 Jan 2019 22:48:53 +0000
Message-ID: <48637.rc248481013@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248481013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/elementary/contractor.nix b/nixos/modules/services/desktops/elementary/contractor.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  ###### interface
> +
> +  options = {
> +
> +    services.elementary.contractor = {
> +
> +      enable = mkOption {

Use `mkEnableOption "contractor, a desktop-wide extension service used by elementary"`
