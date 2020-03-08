From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: init at 0.1.2
Date: Sun, 08 Mar 2020 14:44:02 +0000
Message-ID: <81919.rc389375682@nixpkgs.nixlore.dev>
In-Reply-To: <81919.rc389351968@nixpkgs.nixlore.dev>
References: <81919@nixpkgs.nixlore.dev> <81919.rc389351968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81919#discussion_r389375682
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/cached-nix-shell/default.nix b/pkgs/tools/nix/cached-nix-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  CNS_IN_NIX_BUILD = "1";
> +
> +  meta = with stdenv.lib; {
> +    description = "Instant startup time for nix-shell";
> +    homepage = "https://github.com/xzfc/cached-nix-shell";
> +    license = with licenses; [ unlicense /* or */ mit ];

I prefer to publish it as a public domain, so I've chosen the Unlicense. However, perhaps the Unlicense might not be well-accepted by everyone, therefore I've added MIT as a fallback.

See also:
* https://github.com/BurntSushi/ripgrep/blob/master/FAQ.md#how-is-ripgrep-licensed
* https://opensource.stackexchange.com/a/5602
