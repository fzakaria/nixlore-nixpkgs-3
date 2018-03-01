From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Thu, 01 Mar 2018 02:14:44 +0000
Message-ID: <36109.rc171446741@nixpkgs.nixlore.dev>
In-Reply-To: <36109.rc171216696@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev> <36109.rc171216696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#discussion_r171446741
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cargoSha256 = "0zpdsq96xffdcgi4b9s5gj0v0j4riqp0frqwqv8d4sczhlp2yq31";
> +
> +  meta = with stdenv.lib; {
> +    description = "GTK ui for neovim written in rust using gtk-rs bindings. With ligatures support.";
> +    homepage = https://github.com/daa84/neovim-gtk;
> +    license = with licenses; [ gpl3 ];
> +    platforms = platforms.all;

With github you still need someone to accept the PRs. Maybe a searchengine to search across different (user) overlays could work better, kind of what luarocks.org does. There is a default "root" repository but you can expand your search with user channels. 
For instance I have a few nix packages available locally I don't mind making public but that don't meet yet nixos standards (ns-3/lkl improvements/castxml/pygccxml/mptcpanalyzer etc).
