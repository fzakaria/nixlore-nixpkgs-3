From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Wed, 19 Sep 2018 01:15:11 +0000
Message-ID: <46753.rc218642104@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc218339397@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc218339397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r218642104
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    mv build/openspin $out/bin/openspin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Compiler for SPIN/PASM languages for Parallax Propeller MCU";
> +    longDescription = ''
> +      Compiler for SPIN/PASM languages for Parallax Propeller MCU.

Should I just leave the long description blank?
