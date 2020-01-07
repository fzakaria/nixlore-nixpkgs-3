From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document the loaOf type deprecation
Date: Tue, 07 Jan 2020 21:33:36 +0000
Message-ID: <77109.rc363961465@nixpkgs.nixlore.dev>
In-Reply-To: <77109.patch.fa3919de5fd2@nixpkgs.nixlore.dev>
References: <77109@nixpkgs.nixlore.dev> <77109.patch.fa3919de5fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77109#discussion_r363961465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -357,6 +357,40 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
>        <link linkend="opt-services.httpd.virtualHosts">services.httpd.virtualHosts.&lt;name&gt;.useACMEHost</link>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     For NixOS configuration options, the <literal>loaOf</literal> type has
> +     been deprecated and will be removed in a future release. In nixpkgs,
> +     options of this type have be rewritten using <literal>attrsOf</literal>

The options themselves haven't been rewritten to use `attrsOf` though, just the definitions have been changed from lists to attrs.
