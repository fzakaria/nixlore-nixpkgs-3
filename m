From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwona (font): init at 0_995
Date: Wed, 01 Nov 2017 02:41:37 +0000
Message-ID: <31067.rc148172055@nixpkgs.nixlore.dev>
In-Reply-To: <31067.patch.1264a3b29ddd@nixpkgs.nixlore.dev>
References: <31067@nixpkgs.nixlore.dev> <31067.patch.1264a3b29ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31067#discussion_r148172055
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iwona/default.nix b/pkgs/data/fonts/iwona/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "1dcpn13bd31dw7ir0s722bv3nk136dy6qsab0kznjbzfqd7agswa";
> +
> +  meta = with stdenv.lib; {
> +    description = "A two-element sans-serif typeface, created by Małgorzata Budyta";
> +    homepage = http://jmn.pl/en/kurier-i-iwona/;
> +    # "[...] GUST Font License (GFL), which is a free license, legally

I don't think we need this particular comment above the license. If they say it's legally equivalent, I think we can use the lppl you are using.
