From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Fri, 07 Jun 2019 05:55:47 +0000
Message-ID: <62753.rc291460389@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291052668@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291052668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291460389
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Ledger Live (Desktop)";
> +    longDescription = ''
> +      Ledger Live (Desktop)
> +    '';
> +    homepage = https://www.ledger.com/live;

@alexarice why i thought urls were first class?
