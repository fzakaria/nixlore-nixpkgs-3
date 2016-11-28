From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Mon, 28 Nov 2016 12:38:23 +0000
Message-ID: <11886.rc89772742@nixpkgs.nixlore.dev>
In-Reply-To: <11886.rc89715201@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev> <11886.rc89715201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#discussion_r89772742
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -412,11 +459,59 @@ in
> [...]
> +          By default <literal>pam-u2f</literal> module does not inform user
> +          that he needs to use the u2f device, it just waits without a prompt.
> +
> +          If you sen this option to <literal>true</literal>,
> +          <literal>cue</literal> option is added to <literal>pam-u2f</literal>
> +          module and reminder message will be displayed.
> +        '';
> +      };

@fpletz now, one year after I pushed that, I know lot more about nix :-) I try to refactor.

Thank you for your review.
