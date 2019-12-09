From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:12:55 +0000
Message-ID: <75389.rc355736687@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355736687
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -167,11 +167,11 @@ services.xserver.displayManager.enable = mkOption {
> [...]
> -  <example xml:id='ex-option-declaration-eot-backend-gdm'>
> -   <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>gdm</literal> module</title>
> +  <example xml:id='ex-option-declaration-eot-backend-slim'>
> +   <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>slim</literal> module</title>
>  <screen>
>  services.xserver.displayManager.enable = mkOption {
> -  type = with types; nullOr (enum [ "gdm" ]);
> +  type = with types; nullOr (enum [ "slim" ]);

```suggestion
  type = with types; nullOr (enum [ "gdm" ]);
```
