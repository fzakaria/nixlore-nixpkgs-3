From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sun, 12 Jan 2020 19:45:47 +0000
Message-ID: <75561.rc365606017@nixpkgs.nixlore.dev>
In-Reply-To: <75561.rc357938090@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.rc357938090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r365606017
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unstick/default.nix b/pkgs/os-specific/linux/unstick/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  sourceRoot = "source/src";
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ libseccomp ];
> +
> +  meta = {
> +    homepage = https://github.com/kwohlfahrt/unstick;

Fixed.
