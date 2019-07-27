From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: init at 2019-07-26
Date: Sat, 27 Jul 2019 23:38:52 +0000
Message-ID: <65436.rc307980632@nixpkgs.nixlore.dev>
In-Reply-To: <65436.rc307948990@nixpkgs.nixlore.dev>
References: <65436@nixpkgs.nixlore.dev> <65436.rc307948990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65436#discussion_r307980632
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kubernetes-linkerd-${version}";
> +  version = "stable-2.4.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/linkerd/linkerd2/releases/download/${version}/linkerd2-cli-${version}-linux";

fixed
