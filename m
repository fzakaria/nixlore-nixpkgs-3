From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 11:55:10 +0000
Message-ID: <25955.rc125181466@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181466
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +}
> +    </screen>
> +
> +    <para>
> +      <literal>pathsToLink</literal> tells Nixpkgs to only link the paths listed
> +      which gets rid of the extra stuff in the profile.
> +      <filename>/bin</filename> and <filename>/share</filename> are good
> +      defaults for a user environment, getting rid of the clutter. If you are

`defaults for a clutter free user environment` is shorter.
