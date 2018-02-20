From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic: uninit
Date: Tue, 20 Feb 2018 10:26:02 +0000
Message-ID: <35180.rc169274694@nixpkgs.nixlore.dev>
In-Reply-To: <35180.patch.663d6e8f9d02@nixpkgs.nixlore.dev>
References: <35180@nixpkgs.nixlore.dev> <35180.patch.663d6e8f9d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35180#discussion_r169274694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
> @@ -231,6 +231,14 @@ following incompatible changes:</para>
>        <literal>Option "XkbRules" "base"</literal> may result in broken keyboard layout.
>      </para>
>    </listitem>
> +  <listitem>
> +    <para>
> +      The <literal>attic</literal> packaged was removed. A maintained fork called
> +      <link xlink:href="https://www.borgbackup.org/">Borg</link> should be used instead.

Would it make sense to also add `attic = borg;` in `pkgs/top-level/aliases.nix`?
