From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Thu, 11 Jun 2020 05:39:10 +0000
Message-ID: <88577.rc438553270@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc438364682@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc438364682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r438553270
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,105 @@
> [...]
> +  dontBuild = true;
> +  dontUnpack = true;
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +
> +  installPhase = ''
> +    installManPage ${msrc}

i didn't think of it because this started out as a quick and dirty package
added the suggestion, thanks
