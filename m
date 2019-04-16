From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stretchly: init at 0.19.1
Date: Tue, 16 Apr 2019 18:36:48 +0000
Message-ID: <59383.rc275938048@nixpkgs.nixlore.dev>
In-Reply-To: <59383.patch.1c39349ee7a8@nixpkgs.nixlore.dev>
References: <59383@nixpkgs.nixlore.dev> <59383.patch.1c39349ee7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59383#discussion_r275938048
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      $out/lib/stretchly/stretchly
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "break time reminder app";
> +    longDescription = ''
> +      stretchly is a cross-platform electron app that reminds you to take

Plese [capitalize](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) the first letter of `description` and `longDescription`.
