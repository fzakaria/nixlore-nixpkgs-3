From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Convert maintainer file entries to attributes, add github handles
Date: Wed, 28 Feb 2018 14:57:46 +0000
Message-ID: <36119.rc171271164@nixpkgs.nixlore.dev>
In-Reply-To: <36119.patch.060657dfb123@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev> <36119.patch.060657dfb123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119#discussion_r171271164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/maintainers.nix b/lib/maintainers.nix
> @@ -1,799 +1,3946 @@
> [...]
> +  disassembler = {
> +    email = "disasm@gmail.com";
> +    github = "disassembler";
> +    name = "Samuel Leathers";
> +  };
> +  dizfer = {
> +    email = "david@izquierdofernandez.com";
> +    githu

Should be @gavinrogers, see https://github.com/NixOS/nixpkgs/pull/35714
