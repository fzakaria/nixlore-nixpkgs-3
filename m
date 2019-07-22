From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: init at 0.7.0-beta
Date: Mon, 22 Jul 2019 13:36:00 +0000
Message-ID: <65263.rc305847869@nixpkgs.nixlore.dev>
In-Reply-To: <65263.patch.cd508010731d@nixpkgs.nixlore.dev>
References: <65263@nixpkgs.nixlore.dev> <65263.patch.cd508010731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65263#discussion_r305847869
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/lnd.nix b/pkgs/applications/altcoins/lnd.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0d6m1vfy33rg6d7qmkpydiypav1girxsnxan9njyjz0vhinmq0sx";
> +  };
> +
> +  modSha256 = "0akxi7xhyz7xx0vc003abidva02sp940cc2gfjg4fmzkc95cajc9";
> +
> +  meta = with lib; {
> +    description = "Lightning Network Daemon";
> +    homepage = https://github.com/lightningnetwork/lnd;

Please put the URL in quotes.
