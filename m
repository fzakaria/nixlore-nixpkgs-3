From: "a4d442663580" <a4d442663580@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Mon, 29 May 2017 06:18:13 +0000
Message-ID: <26173.rc118871564@nixpkgs.nixlore.dev>
In-Reply-To: <26173.patch.8cc02b4ed635@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev> <26173.patch.8cc02b4ed635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#discussion_r118871564
X-GitHub-Login: a4d442663580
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

Should this be `SHOULD` and the next line be `MUST`, for clarity's sake?
 ref: https://www.ietf.org/rfc/rfc2119.txt.
