From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 10 Feb 2019 11:43:12 +0000
Message-ID: <55510.rc255333987@nixpkgs.nixlore.dev>
In-Reply-To: <55510@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r255333987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -52,6 +52,20 @@
> [...]
> +     The new <varname>hardware.printers</varname> module allows to declaratively configure CUPS printers
> +     via the <varname>ensurePrinters</varname> and
> +     <varname>ensureDefaultPrinter</varname> options.
> +     <varname>ensurePrinters</varname> will never delete existing printers,
> +     but will make sure that the given printers are configured as declared.
> +    </para>
> +    <para>
> +     These options will never delete existing databases and users, especially

Printers or databases?

```suggestion
     These options will never delete existing printers and users, especially
```
