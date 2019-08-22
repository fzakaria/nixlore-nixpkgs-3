From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: adding jormungandr service
Date: Thu, 22 Aug 2019 01:36:40 +0000
Message-ID: <67213.rc316466006@nixpkgs.nixlore.dev>
In-Reply-To: <67213.patch.ddc0521ebf64@nixpkgs.nixlore.dev>
References: <67213@nixpkgs.nixlore.dev> <67213.patch.ddc0521ebf64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67213#discussion_r316466006
X-GitHub-Login: aanderse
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

No good example?
