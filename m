From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psi-plus: init at 0.16.572.639
Date: Wed, 08 Mar 2017 21:40:46 +0000
Message-ID: <23597.rc105029985@nixpkgs.nixlore.dev>
In-Reply-To: <23597.patch.cea6a24bfcfc@nixpkgs.nixlore.dev>
References: <23597@nixpkgs.nixlore.dev> <23597.patch.cea6a24bfcfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23597#discussion_r105029985
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  NIX_CFLAGS_COMPILE="-I${qca2}/include/QtCrypto";
> +
> +  NIX_LDFLAGS="-lqca";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Psi+, an XMPP (Jabber) client";

Would say that description should be like XMPP (Jabber) client, Psi+ is in a way the name of the program, in which guidelines say shouldn't start with.
