From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Thu, 01 Mar 2018 09:06:19 +0000
Message-ID: <35263.rc171496850@nixpkgs.nixlore.dev>
In-Reply-To: <35263.patch.bbea9ff3192d@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev> <35263.patch.bbea9ff3192d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#discussion_r171496850
X-GitHub-Login: Mic92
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

Can you specify platforms here? In doubt only add those, where you have tested it actually.
