From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Tue, 01 Oct 2019 17:49:08 +0000
Message-ID: <69020.rc330189702@nixpkgs.nixlore.dev>
In-Reply-To: <69020.rc330069268@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev> <69020.rc330069268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#discussion_r330189702
X-GitHub-Login: minijackson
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

Oh damn I missed that x)
