From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Mon, 10 Feb 2020 14:25:34 +0000
Message-ID: <77347.rc377093159@nixpkgs.nixlore.dev>
In-Reply-To: <77347.rc365295310@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.rc365295310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r377093159
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.xml b/doc/builders/packages/urxvt.xml
> @@ -0,0 +1,90 @@
> [...]
> +  <para>
> +   If the plugin is itself a perl package that needs to be imported from
> +   other plugins or scripts, add the following passthrough:
> +   <programlisting>passthru.perlPackages = [ "self" ];
> +</programlisting>
> +   This will make the urxvt wrapper pick up the dependency and set up the perl
> +   path accordingly.
> +  </para>

O.K, nice :) Feel free to mark this conversation and the others as resolved.
