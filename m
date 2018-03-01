From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Thu, 01 Mar 2018 20:27:40 +0000
Message-ID: <35263.rc171684019@nixpkgs.nixlore.dev>
In-Reply-To: <35263.rc171496850@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev> <35263.rc171496850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#discussion_r171684019
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/parity/parity.nix b/pkgs/applications/altcoins/parity/parity.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # Some checks failed
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast, light, robust Ethereum implementation";
> +    homepage = http://parity.io;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.akru ];

Yes, set linux.
