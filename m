From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Tue, 01 Oct 2019 13:52:20 +0000
Message-ID: <69020.rc330069268@nixpkgs.nixlore.dev>
In-Reply-To: <69020.patch.78a0d4395957@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev> <69020.patch.78a0d4395957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#discussion_r330069268
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "GUI for neovim, without any web bloat";
> +    homepage = "https://github.com/vhakulinen/gnvim";
> +    license     = licenses.mit;
> +    maintainers =  with maintainers; [ minijackson ];
> +    #inherit (neovim.meta) platforms;

remove
