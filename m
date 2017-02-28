From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 10:14:15 +0000
Message-ID: <23188.rc103419301@nixpkgs.nixlore.dev>
In-Reply-To: <23188.rc103090723@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.rc103090723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103419301
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ]; # taken from the debian yasr package
> +  
> +  meta = {
> +    homepage = "http://yasr.sourceforge.net";
> +    description = "A general-purpose console screen reader";
> +    longDescription = "Yasr is a general-purpose console screen reader for GNU/Linux and other Unix-like operating systems.";
> +    platforms = stdenv.lib.platforms.unix;
> +    license = stdenv.lib.licenses.gpl2;

@Mic92 I just put myself in stdenv.lib.maintainers. Is it something allowed?
