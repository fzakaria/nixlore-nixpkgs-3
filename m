From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:19:35 +0000
Message-ID: <48637.rc248527642@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248481013@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248481013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248527642
X-GitHub-Login: worldofpeace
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

I'll do that for the files module as well https://github.com/NixOS/nixpkgs/pull/48637/commits/2c18ce053cfdddae8fc32fca8bc4c9db34ae8dc8
