From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: introduce imap0, imap1
Date: Tue, 04 Jul 2017 22:27:09 +0000
Message-ID: <25543.rc125533877@nixpkgs.nixlore.dev>
In-Reply-To: <25543.rc125365631@nixpkgs.nixlore.dev>
References: <25543@nixpkgs.nixlore.dev> <25543.rc125365631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25543#discussion_r125533877
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -77,15 +77,30 @@ rec {
> [...]
> +  /* deprecated:
> +
> +     For historical reasons, imap has an index starting at 1.
> +
> +     But for consistency with the rest of the library we want an index
> +     starting at zero.
> +  */
> +  imap = imap1;

fixed in 54a81c88aaa524a4b5de26870f81074ea247451d
