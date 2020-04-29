From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 05:51:34 +0000
Message-ID: <86288.rc417080759@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417080759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,246 @@
> [...]
> +   </para>
> +
> +   <para>
> +    If you’d only like certain omissions you can use <xref linkend="opt-environment.gnome3.excludePackages"/>.
> +    Note, this only removes things installed in the gnome3 module from <xref linkend="opt-environment.systemPackages"/>.
> +    Certain applications require an entire nixos module, like <literal>evince</literal> or <literal>geary</literal>.
> +    Search for GNOME apps under the <literal>programs.*</literal> namespace with the
> +    <link xlink:href="https://nixos.org/nixos/options.html#">NixOS options search</link> to find which option to disable.

I think it still makes greater sense to link to the actual repo to see what is actually enabled. Or list them here.
