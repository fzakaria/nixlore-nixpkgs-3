From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/piwik: clarifies setup documentation
Date: Tue, 01 Aug 2017 10:02:15 +0000
Message-ID: <27820.rc130567485@nixpkgs.nixlore.dev>
In-Reply-To: <27820.patch.d690701ff75e@nixpkgs.nixlore.dev>
References: <27820@nixpkgs.nixlore.dev> <27820.patch.d690701ff75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27820#discussion_r130567485
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik-doc.xml b/nixos/modules/services/web-apps/piwik-doc.xml
> @@ -23,16 +23,24 @@
> [...]
>          GRANT ALL PRIVILEGES ON piwik.* TO 'piwik'@'localhost';
>        </programlisting>
> +
>        Then fill in <literal>piwik</literal> as database user and database name, and leave the password field blank.
> -      This works with MariaDB and MySQL. This authentication works by allowing only the <literal>piwik</literal> unix
> -      user to authenticate as <literal>piwik</literal> database (without needing a password), but no other users.
> +      This authentication works by allowing only the <literal>piwik</literal> unix user to authenticate as
> +      <literal>piwik</literal> database (without needing a password), but no other users.

While you are at it, “to authenticate as piwik database **user** (without needing a password)” would probably make more sense?
