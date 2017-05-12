From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: trash 0.9.0
Date: Fri, 12 May 2017 14:32:16 +0000
Message-ID: <25713.rc116244854@nixpkgs.nixlore.dev>
In-Reply-To: <25713.patch.232ff39115b9@nixpkgs.nixlore.dev>
References: <25713@nixpkgs.nixlore.dev> <25713.patch.232ff39115b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25713#discussion_r116244854
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/trash/default.nix b/pkgs/os-specific/darwin/trash/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/man/man1
> +    install -m 0755 trash $out/bin
> +    install -m 0444 trash.1 $out/share/man/man1
> +  '';
> +
> +  meta = {

Please provide more metainformation.
