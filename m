From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Mon, 29 May 2017 08:10:09 +0000
Message-ID: <26173.rc118886071@nixpkgs.nixlore.dev>
In-Reply-To: <26173.rc118871564@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev> <26173.rc118871564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#discussion_r118886071
X-GitHub-Login: rht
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

Yeah, that makes sense. The date is sufficient for a version. And I suppose the case for `1.0pre` as described in L261 happens when the pre-release cycle spans over several weeks.
