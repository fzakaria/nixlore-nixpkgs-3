From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:10:25 +0000
Message-ID: <75389.rc355735843@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355735843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -146,7 +146,7 @@ xlink:href="https://nixos.org/nixpkgs/manual/#sec-package-naming">
>        />), and to extend
>     it in each backend module
>     (<xref
> -      linkend='ex-option-declaration-eot-backend-gdm' />,
> +      linkend='ex-option-declaration-eot-backend-slim' />,

```suggestion
      linkend='ex-option-declaration-eot-backend-gdm' />,
    <xref
      linkend='ex-option-declaration-eot-backend-slim' />,
```
