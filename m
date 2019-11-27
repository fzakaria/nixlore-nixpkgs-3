From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: mention icons & themes folders
Date: Wed, 27 Nov 2019 21:55:21 +0000
Message-ID: <74376.rc351512455@nixpkgs.nixlore.dev>
In-Reply-To: <74376.patch.f58ad3b6e896@nixpkgs.nixlore.dev>
References: <74376@nixpkgs.nixlore.dev> <74376.patch.f58ad3b6e896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74376#discussion_r351512455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -652,6 +662,16 @@ args.stdenv.mkDerivation (args // {
>           </variablelist>
>          </listitem>
>         </varlistentry>
> +       <varlistentry>
> +        <term>
> +         If it’s a <emphasis>desktop theme</emphasis>:

Desktop theme is ambiguous. Icon themes are also themes; so are [sound themes](https://specifications.freedesktop.org/sound-theme-spec/latest/). Maybe GTK and Qt themes, or whatever?
