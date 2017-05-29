From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Mon, 29 May 2017 07:04:59 +0000
Message-ID: <26173.rc118876676@nixpkgs.nixlore.dev>
In-Reply-To: <26173.rc118871564@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev> <26173.rc118871564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#discussion_r118876676
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -254,10 +254,13 @@ bound to the variable name <varname>e2fsprogs</varname> in
>    dash) — e.g., <literal>"hello-0.3.1rc2"</literal>.</para></listitem>
> 
>    <listitem><para>If a package is not a release but a commit from a repository, then
> -  the version part of the name <emphasis>must</emphasis> be the date of that
> +  the version part of the name should be the date of that

@a4d442663580 Do you mean, capitalized words?
If we want to follow this language recommendation for clarity sake then I would use "MAY" on line 261 instead of "can" and "MUST" instead of "should" on line 262.
