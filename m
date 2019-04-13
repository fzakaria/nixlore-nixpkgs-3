From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sat, 13 Apr 2019 22:41:01 +0000
Message-ID: <56250.rc275134891@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r275134891
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp ${src} $out/bin/TabNine
> +    chmod +x $out/bin/TabNine
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "TabNine is the all-language autocompleter. It uses machine learning to provide responsive, reliable, and relevant suggestions.";
> +    homepage = https://tabnine.com/;
> +    license = stdenv.lib.licenses.unfreeRedistributable;

How do you know we have permission to redistribute it?
