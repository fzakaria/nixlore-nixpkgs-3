From: "stefan-mihaila" <stefan-mihaila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: init at 0.7.0-beta
Date: Mon, 22 Jul 2019 15:31:30 +0000
Message-ID: <65263.rc305908847@nixpkgs.nixlore.dev>
In-Reply-To: <65263.rc305847548@nixpkgs.nixlore.dev>
References: <65263@nixpkgs.nixlore.dev> <65263.rc305847548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65263#discussion_r305908847
X-GitHub-Login: stefan-mihaila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/lnd.nix b/pkgs/applications/altcoins/lnd.nix
> @@ -0,0 +1,23 @@
> [...]
> +  modSha256 = "0akxi7xhyz7xx0vc003abidva02sp940cc2gfjg4fmzkc95cajc9";
> +
> +  meta = with lib; {
> +    description = "Lightning Network Daemon";
> +    homepage = https://github.com/lightningnetwork/lnd;
> +    license = lib.licenses.mit;
> +    maintainers = with maintainers; [ cypherpunk2140 ];
> +    platforms = platforms.unix;

I was under the impression `lnd` doesn't work on Windows, but I was wrong, good catch.
