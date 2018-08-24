From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: init at 1.0.5
Date: Fri, 24 Aug 2018 02:18:20 +0000
Message-ID: <45361.rc212506250@nixpkgs.nixlore.dev>
In-Reply-To: <45361.rc212496356@nixpkgs.nixlore.dev>
References: <45361@nixpkgs.nixlore.dev> <45361.rc212496356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45361#discussion_r212506250
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wabt/default.nix b/pkgs/development/tools/wabt/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [ python3 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The WebAssembly Binary Toolkit";
> +    longDescription = ''
> +      WABT (we pronounce it "wabbit") is a suite of tools for WebAssembly,
> +      including:
> +      <itemizedlist>

Oh indeed! I was confusing `longDescription` with module options. Pushing an updated version, thanks!
