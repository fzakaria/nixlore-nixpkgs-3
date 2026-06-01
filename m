From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.1.0
Date: Mon, 01 Jun 2026 13:51:37 +0000
Message-ID: <492567.rc3334632923@nixpkgs.nixlore.dev>
In-Reply-To: <492567.patch.4be568f1eaaa@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.patch.4be568f1eaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r3334632923
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260601135137.wwEV-THeZogmGa3imbFn7Or4YGFwPf82t74pPjzaOxc@z>

> diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      plasma5support
> +      kcontacts
> +      ktexttemplate
> +      akonadi
> +      akonadi-contacts
> +    ]
> +    ++ [ libgit2 ];
> +

No `versionCheckHook` ? Would be nice to have.
