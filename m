From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-you-should-use: init at 1.1.0
Date: Sun, 30 Jun 2019 01:01:36 +0000
Message-ID: <63920.rc298814904@nixpkgs.nixlore.dev>
In-Reply-To: <63920.rc298811492@nixpkgs.nixlore.dev>
References: <63920@nixpkgs.nixlore.dev> <63920.rc298811492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63920#discussion_r298814904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-you-should-use/default.nix b/pkgs/shells/zsh/zsh-you-should-use/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/MichaelAquilina/zsh-you-should-use;

Have we reached some consensus which syntax should be preferred? The majority of all packages still uses this syntax.
