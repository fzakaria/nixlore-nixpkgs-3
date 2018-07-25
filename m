From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: init at 1.0.4
Date: Wed, 25 Jul 2018 04:50:51 +0000
Message-ID: <43841.rc204980394@nixpkgs.nixlore.dev>
In-Reply-To: <43841.patch.7d9182c80031@nixpkgs.nixlore.dev>
References: <43841@nixpkgs.nixlore.dev> <43841.patch.7d9182c80031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43841#discussion_r204980394
X-GitHub-Login: ryantm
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

URLs don't need quotes around them in Nix, can you remove them?
