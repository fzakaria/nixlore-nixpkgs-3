From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whipper: replace morituri
Date: Fri, 14 Sep 2018 17:55:15 +0000
Message-ID: <46609.rc217793874@nixpkgs.nixlore.dev>
In-Reply-To: <46609.patch.884c629832c6@nixpkgs.nixlore.dev>
References: <46609@nixpkgs.nixlore.dev> <46609.patch.884c629832c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46609#discussion_r217793874
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/accuraterip-checksum/default.nix b/pkgs/tools/audio/accuraterip-checksum/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    install -D -m755 accuraterip-checksum "$out/bin/accuraterip-checksum"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A C99 commandline program to compute the AccurateRip checksum of singletrack WAV files";

I think this description could be simplified to "Computes the AccurateRip checksum of singletrack WAV files".
