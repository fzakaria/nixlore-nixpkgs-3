From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flac123: init at 0.0.12
Date: Thu, 20 Jul 2017 15:53:46 +0000
Message-ID: <27520.rc128556374@nixpkgs.nixlore.dev>
In-Reply-To: <27520.rc128553545@nixpkgs.nixlore.dev>
References: <27520@nixpkgs.nixlore.dev> <27520.rc128553545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27520#discussion_r128556374
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flac123/default.nix b/pkgs/applications/audio/flac123/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  buildInputs = [ autoconf automake flac libao libogg popt ];
> +
> +  meta = {
> +    homepage = http://flac-tools.sourceforge.net/;
> +    description = "A command-line program for playing FLAC audio files";
> +    platforms = stdenv.lib.platforms.all;

@joachifm Done. Thanks!
