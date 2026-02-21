From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Sat, 21 Feb 2026 12:48:26 +0000
Message-ID: <492567.rc2836155836@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc2835940704@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc2835940704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2836155836
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221124826.TKnD5-VBf7Qq8jgiUcy37OS5wrjGL6KkYjyozI-eXS8@z>

> diff --git a/pkgs/kde/misc/kraft/default.nix b/pkgs/kde/misc/kraft/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    plasma5support
> +    kcontacts
> +    ktexttemplate
> +    akonadi
> +    akonadi-contacts
> +  ];
> +
> +  meta = {

Added mainProgram and myself as the maintainer. 

I think there should be no team as this is not strictly a kde project? I'm not sure, I'm new here.
