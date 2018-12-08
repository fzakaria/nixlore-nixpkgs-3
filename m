From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: mention symlinkJoin in multiple-outputs section
Date: Sat, 08 Dec 2018 04:27:15 +0000
Message-ID: <36886.rc239993135@nixpkgs.nixlore.dev>
In-Reply-To: <36886.rc239891629@nixpkgs.nixlore.dev>
References: <36886@nixpkgs.nixlore.dev> <36886.rc239891629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36886#discussion_r239993135
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
> @@ -101,6 +101,13 @@
>     contain <varname>$outputBin</varname> and <varname>$outputLib</varname> are
>     also added. (See <xref linkend="multiple-output-file-type-groups" />.)
>    </para>
> +
> +  <para>
> +   In some cases it may be desirable to combine different outputs under a
> +   single store path. A function <literal>symlinkJoin</literal> can be used to
> +   do this (Note that it may negate some closure size benefits of using a

Done!
