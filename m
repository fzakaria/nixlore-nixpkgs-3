From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: mention icons & themes folders
Date: Thu, 28 Nov 2019 23:28:14 +0000
Message-ID: <74376.rc351943071@nixpkgs.nixlore.dev>
In-Reply-To: <74376.rc351512455@nixpkgs.nixlore.dev>
References: <74376@nixpkgs.nixlore.dev> <74376.rc351512455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74376#discussion_r351943071
X-GitHub-Login: c0bw3b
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

It's not just GTK and Qt though. It could be E17 themes, a login manager theme, maybe even a Grub or Plymouth one.
