From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Tue, 24 Jul 2018 14:43:05 +0000
Message-ID: <43976.rc204784631@nixpkgs.nixlore.dev>
In-Reply-To: <43976.patch.7ecc21b37e40@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev> <43976.patch.7ecc21b37e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#discussion_r204784631
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A client for the MANAGESIEVE Protocol";
> +    longDescription = ''
> +      This is sieve-connect. A client for the ManageSieve protocol,
> +      as specifed in RFC 5804. Historically, this was MANAGESIEVE as
> +      implemented by timsieved in Cyrus IMAP.
> +    '';
> +    homepage = "https://github.com/philpennock/sieve-connect";

quotes are not needed around URLs
