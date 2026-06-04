From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Thu, 04 Jun 2026 18:29:47 +0000
Message-ID: <492567.rc3358094736@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc3334632923@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc3334632923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r3358094736
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604182947.5IppbmghCO-i053mqXKCpHLSPmxvxUIculLISNIB47A@z>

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

Not adding since I can't make it work, presumably because of extra output
