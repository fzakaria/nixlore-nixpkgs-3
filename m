From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ease radicale upgrade
Date: Mon, 18 Sep 2017 13:02:56 +0000
Message-ID: <29521.rc139415264@nixpkgs.nixlore.dev>
In-Reply-To: <29521.patch.28c2cea84702@nixpkgs.nixlore.dev>
References: <29521@nixpkgs.nixlore.dev> <29521.patch.28c2cea84702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29521#discussion_r139415264
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -107,7 +107,7 @@ rmdir /var/lib/ipfs/.ipfs
>        The <literal>mysql</literal> default <literal>dataDir</literal> has changed from <literal>/var/mysql</literal> to <literal>/var/lib/mysql</literal>.
>      </para>
>      <para>
> -      Radicale's default package has changed from 1.x to 2.x. Instructions to migrate can be found <link xlink:href="http://radicale.org/1to2/"> here </link>. It is also possible to use the newer version by setting the <literal>package</literal> to <literal>radicale2</literal>, which is done automatically when <literal>stateVersion</literal> is 17.09 or higher.
> +      Radicale's default package has changed from 1.x to 2.x. Instructions to migrate can be found <link xlink:href="http://radicale.org/1to2/"> here </link>. It is also possible to use the newer version by setting the <literal>package</literal> to <literal>radicale2</literal>, which is done automatically when <literal>stateVersion</literal> is 17.09 or higher. The <literal>extraArgs</literal> option has been added to allow passing the data migration arguments specified in the instructions; see the <literal>radicale</literal> NixOS test for an example migration.

Maybe add a link to the NixOS test for convenience? https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/radicale.nix
