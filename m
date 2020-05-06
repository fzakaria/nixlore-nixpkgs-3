From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.powerline: Added fish binding
Date: Wed, 06 May 2020 02:10:40 +0000
Message-ID: <86874.rc420509347@nixpkgs.nixlore.dev>
In-Reply-To: <86874.rc419853815@nixpkgs.nixlore.dev>
References: <86874@nixpkgs.nixlore.dev> <86874.rc419853815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86874#discussion_r420509347
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>  
>      install -dm755 "$out/share/tmux"
>      install -m644 "powerline/bindings/tmux/powerline.conf" "$out/share/tmux/powerline.conf"
> +    
> +    install -dm755 "$out/share/fish/vendor_functions.d"
> +    install -m644 "powerline/bindings/fish/powerline-setup.fish" "$out/share/fish/vendor_functions.d/powerline-setup.fish"

ah, I see. okay then
