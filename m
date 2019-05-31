From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:37:15 +0000
Message-ID: <62153.rc289578730@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.229e7834eb25@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.229e7834eb25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289578730
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -162,6 +162,18 @@
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +     The package <literal>avahi</literal> is now built using the well-known
> +     location <literal>/etc/avahi/services</literal> for looking up service
> +     definitions. Additionally the module <option>avahi</option> now supports
> +     custom service definitions via
> +     <option>services.avahi.extraServiceFiles</option>, wich are then placed

```suggestion
     <option>services.avahi.extraServiceFiles</option>, which are then placed
```
