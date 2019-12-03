From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: PRETTY_NAME in /etc/os-release uses the release now
Date: Tue, 03 Dec 2019 12:16:01 +0000
Message-ID: <74850.rc353144531@nixpkgs.nixlore.dev>
In-Reply-To: <74850.patch.0ba3761ba86a@nixpkgs.nixlore.dev>
References: <74850@nixpkgs.nixlore.dev> <74850.patch.0ba3761ba86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74850#discussion_r353144531
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -236,6 +236,13 @@
> [...]
>     </listitem>
> +   <listitem>
> +     <para>
> +       <literal>PRETTY_NAME</literal> in <literal>/etc/os-release</literal>
> +       uses the release now instead of full version
> +       to be more suitable for presentation to the user
> +     </para>
> +   </listitem>

Does this really need to be in the release notes?
