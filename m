From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 18 Sep 2018 08:25:57 +0000
Message-ID: <46753.rc218339397@nixpkgs.nixlore.dev>
In-Reply-To: <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r218339397
X-GitHub-Login: jtojnar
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

No need to repeat the `description` in the `longDescription`.
