From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Thu, 19 Dec 2019 12:19:21 +0000
Message-ID: <75527.rc359832243@nixpkgs.nixlore.dev>
In-Reply-To: <75527.rc358016976@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev> <75527.rc358016976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#discussion_r359832243
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/cli.nix b/pkgs/servers/hasura/cli.nix
> @@ -0,0 +1,33 @@
> +{ buildGoPackage, graphql-engine }:
> +
> +buildGoPackage rec {

Version `1.0.0` does not use go modules yet, it uses dep, see here: https://github.com/hasura/graphql-engine/tree/v1.0.0/cli
