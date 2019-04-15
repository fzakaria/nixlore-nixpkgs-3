From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Mon, 15 Apr 2019 11:02:16 +0000
Message-ID: <58960.c483206584@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-483206584
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and in the postInstall
> 
> ```
> -    cp $src/crumbs-completion.bash $out/share/bash-completion/completions/crumbs
> -    cp $src/crumbs-completion.fish $out/share/fish/vendor_completions.d/crumbs.fish
> +    cp crumbs-completion.bash $out/share/bash-completion/completions/crumbs
> +    cp crumbs-completion.fish $out/share/fish/vendor_completions.d/crumbs.fish
> ```

Wouldn't the reference to `$src` make it more semantically clear what is happening?
