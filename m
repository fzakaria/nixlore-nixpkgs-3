From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 13:33:14 +0000
Message-ID: <27340.rc139310605@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc139310532@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc139310532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139310605
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -30,6 +46,39 @@ in
>          description = "Extra flags passed to the GlusterFS daemon";
>          default = [];
>        };
> +
> +      tlsSettings = mkOption {
> +        description = ''
> +          Make the server communicat via TLS.

I recommend adding a link to the docs: https://gluster.readthedocs.io/en/latest/Administrator%20Guide/SSL/
