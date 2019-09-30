From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.james-yu.latex-workshop: init at 8.2.0
Date: Mon, 30 Sep 2019 15:23:23 +0000
Message-ID: <69816.rc329639920@nixpkgs.nixlore.dev>
In-Reply-To: <69816.rc329588205@nixpkgs.nixlore.dev>
References: <69816@nixpkgs.nixlore.dev> <69816.rc329588205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69816#discussion_r329639920
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -66,6 +90,18 @@ in
> [...]
> +    mktplcRef = {
> +      name = "fish-vscode";
> +      publisher = "skyapps";
> +      version = "0.2.1";
> +      sha256 = "0y1ivymn81ranmir25zk83kdjpjwcqpnc9r3jwfykjd9x0jib2hl";
> +    };
> +    meta = with stdenv.lib; {
> +      license = stdenv.lib.licenses.mit;

Thanks. I changed the license and deleted code from other PR.
