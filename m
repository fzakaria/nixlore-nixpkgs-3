From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.1.0
Date: Sun, 22 Feb 2026 09:25:19 +0000
Message-ID: <492567.rc2837437860@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2837437860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260222092519.pkGl3L65_QhlbbaFL_RV4h8uO8Fw4SXlsIvNCqj3Ibo@z>

> diff --git a/pkgs/kde/misc/kraft/default.nix b/pkgs/kde/misc/kraft/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    plasma5support
> +    kcontacts
> +    ktexttemplate
> +    akonadi
> +    akonadi-contacts
> +  ];
> +
> +  meta = {

Can you please add a `homepage` as well ?
