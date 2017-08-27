From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Literate: init at 2017-05-28
Date: Sun, 27 Aug 2017 06:30:02 +0000
Message-ID: <28224.rc135403699@nixpkgs.nixlore.dev>
In-Reply-To: <28224.patch.916f1a0b8dcf@nixpkgs.nixlore.dev>
References: <28224@nixpkgs.nixlore.dev> <28224.patch.916f1a0b8dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28224#discussion_r135403699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  installPhase = "install -D bin/lit $out/bin/lit";
> +
> +  meta = with stdenv.lib; {
> +    description = "A literate programming tool for any language";
> +    homepage    = http://literate.zbyedidia.webfactional.com/;
> +    license = licenses.mit;
> +    platforms = platforms.unix;

I adapted your package a little to fit our coding standards. Do you want to maintain it?
