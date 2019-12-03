From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: mention icons & themes folders
Date: Tue, 03 Dec 2019 19:10:07 +0000
Message-ID: <74376.rc353368286@nixpkgs.nixlore.dev>
In-Reply-To: <74376.rc353296183@nixpkgs.nixlore.dev>
References: <74376@nixpkgs.nixlore.dev> <74376.rc353296183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74376#discussion_r353368286
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -652,6 +662,17 @@ args.stdenv.mkDerivation (args // {
>           </variablelist>
>          </listitem>
>         </varlistentry>
> +       <varlistentry>
> +        <term>
> +         If it’s a <emphasis>theme</emphasis> for a <emphasis>desktop environment</emphasis>,
> +         a <emphasis>window manager</emphasis> or a <emphasis>display manager</emphasis>:

(saw this after)
no my thinking is that sound themes would be under their own arbo, just like icons
