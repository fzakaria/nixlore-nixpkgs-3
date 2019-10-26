From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexdino: init at 0.1.0
Date: Sat, 26 Oct 2019 11:31:20 +0000
Message-ID: <72017.rc339296725@nixpkgs.nixlore.dev>
In-Reply-To: <72017.patch.74db935c6c33@nixpkgs.nixlore.dev>
References: <72017@nixpkgs.nixlore.dev> <72017.patch.74db935c6c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72017#discussion_r339296725
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hexdino/default.nix b/pkgs/applications/editors/hexdino/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  verifyCargoDeps = true;
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A hex editor with vim like keybindings written in Rust.";
> +    homepage = https://github.com/Luz/hexdino;
> +    license = licenses.MIT;

lowercase MIT
