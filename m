From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: adding jormungandr service
Date: Thu, 22 Aug 2019 05:09:01 +0000
Message-ID: <67213.rc316498066@nixpkgs.nixlore.dev>
In-Reply-To: <67213.rc316466006@nixpkgs.nixlore.dev>
References: <67213@nixpkgs.nixlore.dev> <67213.rc316466006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67213#discussion_r316498066
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jormungandr.nix b/nixos/modules/services/networking/jormungandr.nix
> @@ -0,0 +1,96 @@
> [...]
> +       example = "/etc/secret/jormungandr.yaml";
> +       description = ''
> +         The path of the jormungandr blockchain secret node configuration file in
> +         YAML format. Do not store this in nix store!
> +       '';
> +     };
> +
> +      genesisBlockHash = mkOption {

It's just a hash, but I will put an example. :)
