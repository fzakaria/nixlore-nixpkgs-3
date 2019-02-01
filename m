From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Fri, 01 Feb 2019 10:55:51 +0000
Message-ID: <54659.rc253009534@nixpkgs.nixlore.dev>
In-Reply-To: <54659.rc251224167@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.rc251224167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r253009534
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
> @@ -0,0 +1,84 @@
> [...]
> +       To minimize your dependencies, you should only use this if you
> +       are sure you will need a C compiler as part of running your command.
> +    </para>
> +   </listitem>
> +  </varlistentry>
> +  <varlistentry>
> +   <term>
> +    <literal>writeTextFile</literal>

I missed this thread - sorry!

@danbst It should be possible to use [nixdoc](https://github.com/tazjin/nixdoc) for this, but the current manual structure only includes doc generation for functions in the `lib` folder. It would be nice to do it for functions in the package set (such as the trivial builders), too. Ping me here or on IRC if you want some pointers!
