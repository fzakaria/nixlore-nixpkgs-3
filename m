From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: init at 2.1.2
Date: Sun, 17 Nov 2019 22:29:58 +0000
Message-ID: <73260.rc347163993@nixpkgs.nixlore.dev>
In-Reply-To: <73260.patch.cdd99df55c80@nixpkgs.nixlore.dev>
References: <73260@nixpkgs.nixlore.dev> <73260.patch.cdd99df55c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73260#discussion_r347163993
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -d $out/bin
> +    cp bin/yabai $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tiling window manager for macOS based on binary space partitioning";
> +    homepage = https://github.com/koekeishiya/yabai;
> +    platforms = platforms.darwin;

a maintainer would be cool
