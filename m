From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 21 Oct 2019 00:14:51 +0000
Message-ID: <60788.rc336807329@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336807329
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -22,6 +22,16 @@ let
>        ${cfg.extraConfig}
>      '';
>  
> +  ensureDatabasesOpts = {

@petabyteboy you might be interested in joining our [discussion](https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-541994707) about whether extending the `mysql` and `postgresql` database provisioning options is appropriate for NixOS or not.
