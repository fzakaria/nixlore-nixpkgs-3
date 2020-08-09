From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Undervolt: Make timer optional
Date: Sun, 09 Aug 2020 21:19:50 +0000
Message-ID: <86632.rc467630020@nixpkgs.nixlore.dev>
In-Reply-To: <86632.patch.f5856db1b836@nixpkgs.nixlore.dev>
References: <86632@nixpkgs.nixlore.dev> <86632.patch.f5856db1b836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86632#discussion_r467630020
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -666,6 +666,13 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       since Nextcloud doesn't support upgrades across multiple major versions.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>undervolt</literal> option longer needs to apply its settings

```suggestion
      The <literal>undervolt</literal> option no longer needs to apply its settings
```
