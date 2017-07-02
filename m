From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 12:17:11 +0000
Message-ID: <25955.rc125181850@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181850
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +
> +    <para>
> +      After building that new environment, look through
> +      <filename>~/.nix-profile</filename> to make sure everything is there that
> +      we wanted. Discerning readers will note that some files are missing. Look
> +      inside <filename>~/.nix-profile/share/man/man1/</filename> to verify this.
> +      There are no man pages for any of the Nix tools! This is because some
> +      packages like Nix have multiple outputs for things like documentation (see

DocBook is a hyperlinked format, so just link to the section.
