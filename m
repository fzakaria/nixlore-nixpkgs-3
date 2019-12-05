From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Thu, 05 Dec 2019 08:01:10 +0000
Message-ID: <74998.rc354154508@nixpkgs.nixlore.dev>
In-Reply-To: <74998@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r354154508
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  doCheck = true;
> +
> +  # XXX Missing maintainers?
> +  meta = {
> +    homepage = "http://ttygroup.org/gertty/index.html";
> +    description = "Gertty is a console-based interface to the Gerrit Code Review system.";
> +    licence = stdenv.lib.licenses.asl20;

Typo: `license`. (You can tell this from the ofborg checks failing)
