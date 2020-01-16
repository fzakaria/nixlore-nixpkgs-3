From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 17:22:29 +0000
Message-ID: <77252.rc367549561@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367148232@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367148232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367549561
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    config = mkOption {
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

Ah, sorry, I missed the extra details.
