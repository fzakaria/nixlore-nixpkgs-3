From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 26 Feb 2019 16:56:07 +0000
Message-ID: <55973.rc260385207@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#discussion_r260385207
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fhs-environments.xml b/doc/functions/fhs-environments.xml
> @@ -50,6 +50,58 @@
> [...]
> +  </varlistentry>
> +  <varlistentry>
> +    <term>
> +      <literal>bwrap_args</literal>
> +    </term>
> +    <listitem>
> +      <para>
> +        Any extra arguments tp pass to bubblewrap (which is now the underlying

typo: tp -> to
