From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add module option to set users profile picture
Date: Sun, 06 Oct 2019 08:46:21 +0000
Message-ID: <70492.rc331777680@nixpkgs.nixlore.dev>
In-Reply-To: <70492.patch.67dde26a38a7@nixpkgs.nixlore.dev>
References: <70492@nixpkgs.nixlore.dev> <70492.patch.67dde26a38a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70492#discussion_r331777680
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -122,6 +130,15 @@ in
>          '';
>        };
>  
> +      faces = mkOption {
> +        default = {};
> +        example = { alice = "/path/to/picture"; };
> +        description = ''
> +          the picture to set as a user's profile photo in SDDM

Please start with capital letter and end with dot.
