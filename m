From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecfg: 0.9.1 -> 0.12.0
Date: Sun, 23 Jun 2019 08:17:18 +0000
Message-ID: <63681.rc296470204@nixpkgs.nixlore.dev>
In-Reply-To: <63681.rc296470026@nixpkgs.nixlore.dev>
References: <63681@nixpkgs.nixlore.dev> <63681.rc296470026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63681#discussion_r296470204
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -let version = "0.9.1"; in
> +let version = "0.12.0"; in
>  
>  buildGoPackage {
>    name = "kubecfg-${version}";
>  
>    src = fetchFromGitHub {
> -    owner = "ksonnet";

The `ksonnet` project was discontinued. 
See: https://ksonnet.io/
and
https://github.com/bitnami/kubecfg/issues/247
