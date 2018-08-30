From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Thu, 30 Aug 2018 04:29:20 +0000
Message-ID: <44842.rc213900641@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc212645620@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc212645620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r213900641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,102 @@
> [...]
> +      description = "Path to the zeronet data directory.";
> +    };
> +
> +    logDir = mkOption {
> +      type = types.path;
> +      default = "/var/log/zeronet";
> +      example = "/home/okina/zeronet/log";
> +      description = "Path to the zeronet log directory.";

Is there anything we can do here, or should I mark this as resolved?
