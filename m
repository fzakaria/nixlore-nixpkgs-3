From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udis86: init at 1.7.2
Date: Sat, 31 Aug 2019 14:39:47 +0000
Message-ID: <66099.rc319726137@nixpkgs.nixlore.dev>
In-Reply-To: <66099.rc319724760@nixpkgs.nixlore.dev>
References: <66099@nixpkgs.nixlore.dev> <66099.rc319724760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66099#discussion_r319726137
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-shared"
> +  ];
> +
> +  outputs = [ "bin" "out" "dev" "lib" ];
> +
> +  meta = with stdenv.lib; {

Thanks for the clarification.  I added the platform information.
