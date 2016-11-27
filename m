From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-font-ttf: init at 4.40.1
Date: Sun, 27 Nov 2016 08:24:59 +0000
Message-ID: <20743.rc89685237@nixpkgs.nixlore.dev>
In-Reply-To: <20743.patch.de925e952e47@nixpkgs.nixlore.dev>
References: <20743@nixpkgs.nixlore.dev> <20743.patch.de925e952e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20743#discussion_r89685237
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/terminus-font-ttf/default.nix b/pkgs/data/fonts/terminus-font-ttf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "A clean fixed width TTF font";
> +    longDescription = ''
> +      Monospaced bitmap font designed for long work with computers
> +      (TTF version, mainly for Java applications)
> +    '';
> +    homepage = http://files.ax86.net/terminus-ttf;
> +    license = licenses.ofl;
> +    maintainers = [ "oka.sux@gmail.com" ];

we usually prefer an entry in lib/maintainers.nix instead.
