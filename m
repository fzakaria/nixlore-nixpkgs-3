From: "pinktrink" <pinktrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Sat, 07 Dec 2019 03:28:03 +0000
Message-ID: <75102.rc355096631@nixpkgs.nixlore.dev>
In-Reply-To: <75102.rc354886838@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.rc354886838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r355096631
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -205,6 +205,12 @@
>        This has led to drastically reduced closed sizes for some rust crates since development dependencies are now in the <literal>lib</literal> output.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      <literal>lib.lists.intersperse</literal> has been moved to <literal>\

My bad, I'll change that.
