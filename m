From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: default `environment.homeBinInPath` to false
Date: Tue, 26 Nov 2019 11:41:50 +0000
Message-ID: <72584.rc350691675@nixpkgs.nixlore.dev>
In-Reply-To: <72584.rc341827598@nixpkgs.nixlore.dev>
References: <72584@nixpkgs.nixlore.dev> <72584.rc341827598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72584#discussion_r350691675
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -125,6 +125,12 @@
>        <link linkend="opt-networking.interfaces">networking.interfaces.&lt;name&gt;.…</link> options.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The option <literal>environment.homeBinInPath</literal> has been introduced and defaulted to <literal>false</literal>.

I with your version :) Thanks!
