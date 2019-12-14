From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sat, 14 Dec 2019 20:56:44 +0000
Message-ID: <75561.rc357938090@nixpkgs.nixlore.dev>
In-Reply-To: <75561.patch.733113ed97e0@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.patch.733113ed97e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r357938090
X-GitHub-Login: doronbehar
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

Quotes...
