From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:36:45 +0000
Message-ID: <62153.rc289578667@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.229e7834eb25@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.229e7834eb25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289578667
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -162,6 +162,18 @@
>        which is linked to <literal>fr-toutesvariantes.{aff,dic}</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The package <literal>avahi</literal> is now built using the well-known
> +     location <literal>/etc/avahi/services</literal> for looking up service

"The package <literal>avahi</literal> is now built to look up service definitions from <literal>/etc/avahi/services<literal>"

Perhaps reads better
