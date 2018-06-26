From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: init at 0.9.0
Date: Tue, 26 Jun 2018 13:47:12 +0000
Message-ID: <42565.rc198149229@nixpkgs.nixlore.dev>
In-Reply-To: <42565.rc198085892@nixpkgs.nixlore.dev>
References: <42565@nixpkgs.nixlore.dev> <42565.rc198085892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42565#discussion_r198149229
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Library to Instrument Executable Formats";
> +    homepage = https://lief.quarkslab.com/;
> +    license = [ licenses.asl20 ];
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.lassulus ];
> +  };

Sorry, didn't know about that. Never seen this use before.
