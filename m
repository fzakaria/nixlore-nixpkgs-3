From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: init at 0.1.2
Date: Sun, 08 Mar 2020 09:34:28 +0000
Message-ID: <81919.rc389351968@nixpkgs.nixlore.dev>
In-Reply-To: <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
References: <81919@nixpkgs.nixlore.dev> <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81919#discussion_r389351968
X-GitHub-Login: doronbehar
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

No big deal but why do you have 2 license files? :)
