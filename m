From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: init at 0.1.3
Date: Mon, 07 Oct 2019 22:00:00 +0000
Message-ID: <70615.rc332256673@nixpkgs.nixlore.dev>
In-Reply-To: <70615.patch.2742abcf4287@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev> <70615.patch.2742abcf4287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615#discussion_r332256673
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/act/default.nix b/pkgs/tools/admin/act/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildFlags = [ "-tags netgo" "-tags release" ];
> +
> +  #postInstall =
> +  #''
> +  #  mkdir -p "$out/share/"{bash-completion/completions,zsh/site-functions}
> +  #  $out/bin/eksctl completion bash > "$out/share/bash-completion/completions/eksctl"
> +  #  $out/bin/eksctl completion zsh > "$out/share/zsh/site-functions/_eksctl"
> +  #'';

Please either implement this or remove the dead code.
