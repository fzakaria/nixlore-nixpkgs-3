From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Sat, 10 Jul 2021 13:45:06 +0000
Message-ID: <84446.rc667341134@nixpkgs.nixlore.dev>
In-Reply-To: <84446.rc667189666@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev> <84446.rc667189666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#discussion_r667341134
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -517,6 +517,22 @@
> [...]
> +          <link xlink:href="options.html#opt-services.wordpress.sites"><literal>services.wordpress.sites</literal></link>.
> +        </para>
> +        <para>
> +          Sites definitions that use the old interface are automatically
> +          migrated in the new option. This backward compatibility will
> +          be removed in 22.05.
> +        </para>
> +      </listitem>

The release notes have been written in CommonMark and pandoc has been used to translate it to DocBook (because of the migration period).
