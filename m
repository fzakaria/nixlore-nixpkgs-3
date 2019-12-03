From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: PRETTY_NAME in /etc/os-release uses the release now
Date: Tue, 03 Dec 2019 13:19:57 +0000
Message-ID: <74850.rc353172529@nixpkgs.nixlore.dev>
In-Reply-To: <74850.rc353144531@nixpkgs.nixlore.dev>
References: <74850@nixpkgs.nixlore.dev> <74850.rc353144531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74850#discussion_r353172529
X-GitHub-Login: davidak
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

It has an effect on external tools (like ProtonDB reports), so it's good that users know why that has changed and is not a bug.
