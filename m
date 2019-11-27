From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: mention icons & themes folders
Date: Wed, 27 Nov 2019 21:56:18 +0000
Message-ID: <74376.rc351512712@nixpkgs.nixlore.dev>
In-Reply-To: <74376.patch.f58ad3b6e896@nixpkgs.nixlore.dev>
References: <74376@nixpkgs.nixlore.dev> <74376.patch.f58ad3b6e896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74376#discussion_r351512712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -620,6 +620,16 @@ args.stdenv.mkDerivation (args // {
>           </para>
>          </listitem>
>         </varlistentry>
> +       <varlistentry>
> +        <term>
> +         If it’s an <emphasis>icon pack</emphasis>:

The official terminology is [icon theme](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html).
