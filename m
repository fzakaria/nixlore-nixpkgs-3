From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: update build configuration.
Date: Thu, 02 Apr 2020 09:06:25 +0000
Message-ID: <84087.rc402162292@nixpkgs.nixlore.dev>
In-Reply-To: <84087.patch.0296e678cf58@nixpkgs.nixlore.dev>
References: <84087@nixpkgs.nixlore.dev> <84087.patch.0296e678cf58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84087#discussion_r402162292
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -757,6 +757,12 @@ auth required pam_succeed_if.so uid >= 1000 quiet
>       </warning>
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       TokuDB plugin has been disabled in <package>mariadb</package> 10.5. It is recommended to switch
> +       to RocksDB. See also <link xlink:href="https://jira.mariadb.org/browse/MDEV-19780">MDEV-19780</link>.

Maybe link to https://mariadb.com/kb/en/tokudb/ instead.
