From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Literate: init at 2017-05-28
Date: Mon, 28 Aug 2017 15:51:12 +0000
Message-ID: <28224.rc135559447@nixpkgs.nixlore.dev>
In-Reply-To: <28224.rc135403699@nixpkgs.nixlore.dev>
References: <28224@nixpkgs.nixlore.dev> <28224.rc135403699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28224#discussion_r135559447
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

ignore the CI, for the moment. DMD is broken in unstable because of an gcc upgrade. There is already a pull request to fix this.
