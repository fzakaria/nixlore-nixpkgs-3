From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: base settings on example config
Date: Wed, 02 Dec 2020 15:27:05 +0000
Message-ID: <82584.rc534255659@nixpkgs.nixlore.dev>
In-Reply-To: <82584.patch.5242cec1b817@nixpkgs.nixlore.dev>
References: <82584@nixpkgs.nixlore.dev> <82584.patch.5242cec1b817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82584#discussion_r534255659
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -357,6 +357,13 @@
>       and rebooting.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <literal>services.dnscrypt-proxy2</literal> module now takes the upstream's example configuration and updates it with the user's settings.

I don't find this formulation very clear. Maybe something along "the module changed the default values of all options to match those in upstream's example config". The important info is that default values changed, not really how this works under the hood.
