From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Thu, 15 Nov 2018 08:36:48 +0000
Message-ID: <50316.rc233750608@nixpkgs.nixlore.dev>
In-Reply-To: <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r233750608
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -212,6 +212,68 @@
>       <literal>hardware.ckb-next.*</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>nscd</literal> now disables all caching of
> +      <literal>passwd</literal> and <literal>group</litral> databases by

Should be `</literal>` the closing tag in group
