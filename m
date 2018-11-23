From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Fri, 23 Nov 2018 10:12:13 +0000
Message-ID: <50762.rc235893984@nixpkgs.nixlore.dev>
In-Reply-To: <50762.rc235066449@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.rc235066449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235893984
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -109,6 +109,15 @@
>        without Syncthing resetting the permission on every start.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>ntp</literal> module now has sane default restrictions.

It's not a very informative message. It should either be removed or it should be rewritten with the intention to actually help someone. I.e., someone would be wondering "why was it not sane before?".

If there is *no* case in which this will break for someone, then remove the message. If there is a case in which it can break, describe it as an incompatible change with specifics.
