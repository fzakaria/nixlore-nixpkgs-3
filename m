From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: init at 1.0.4
Date: Thu, 26 Jul 2018 02:43:30 +0000
Message-ID: <43841.rc205316796@nixpkgs.nixlore.dev>
In-Reply-To: <43841.rc204980394@nixpkgs.nixlore.dev>
References: <43841@nixpkgs.nixlore.dev> <43841.rc204980394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43841#discussion_r205316796
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    description = "Customization of kubernetes YAML configurations";
> +    longDescription = ''
> +      kustomize lets you customize raw, template-free YAML files for
> +      multiple purposes, leaving the original YAML untouched and usable
> +      as is.
> +    '';
> +    homepage = "https://github.com/kubernetes-sigs/kustomize";

Didn't know that. Will do so 😄
