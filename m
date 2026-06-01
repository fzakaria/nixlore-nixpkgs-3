From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Mon, 01 Jun 2026 16:22:39 +0000
Message-ID: <492567.rc3335621432@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc3334632923@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc3334632923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r3335621432
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260601162239.J9GhYn3t4mWxMltqioQSXKfRRDrGCgGGqFNbPsa9BXw@z>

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

`Did not find version 2.0.0 in the output of the command /nix/store/janvlb4j4ps08zyd4ili5wqg5mv5bv3j-kraft-invoicing-2.0.0/bin/kraft --version
`

```
/nix/store/janvlb4j4ps08zyd4ili5wqg5mv5bv3j-kraft-invoicing-2.0.0/bin/kraft --version
Setting additional Locale path: "/nix/store/janvlb4j4ps08zyd4ili5wqg5mv5bv3j-kraft-invoicing-2.0.0/bin/../share/locale"
kraft version 2.0.0
QThreadStorage: entry 3 destroyed before end of thread 0x5b562835cd00
QThreadStorage: entry 2 destroyed before end of thread 0x5b562835cd00
```


What's the deal here?
