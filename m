From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-tools, wireguard-go: add update scripts, wireguard-go: 0.0.20181222 -> 0.0.20190517
Date: Sun, 02 Jun 2019 17:49:33 +0000
Message-ID: <62432.rc289651613@nixpkgs.nixlore.dev>
In-Reply-To: <62432.rc289618118@nixpkgs.nixlore.dev>
References: <62432@nixpkgs.nixlore.dev> <62432.rc289618118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62432#discussion_r289651613
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/deps.nix b/pkgs/tools/networking/wireguard-go/deps.nix
> @@ -1,30 +1,57 @@
>  # file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
>  [
> +  {
> +    goPackagePath = "github.com/Microsoft/go-winio";
> +    fetch = {
> +      type = "git";
> +      url = "https://github.com/Microsoft/go-winio";

Opened issue upstream: https://github.com/adisbladis/vgo2nix/issues/22
