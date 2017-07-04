From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 04 Jul 2017 10:43:41 +0000
Message-ID: <25980.rc125444066@nixpkgs.nixlore.dev>
In-Reply-To: <25980.rc125443233@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.rc125443233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r125444066
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
> @@ -41,12 +41,34 @@ bundlerEnv rec {
> [...]
> +    homepage    = https://github.com/nyarly/corundum;
> +    license     = licenses.mit;
> +    maintainers = [ maintainers.nyarly ];
> +    platforms   = platforms.unix;
> +  };
> +}]]>
> +
> +<para>The chief advantage of <literal>bundlerApp</literal> over <literal>bundlerEnv</literal> is the the executables introduced in the environment are precisely those selected in the <literal>exes</literal> list, as opposed to <literal>bundlerEnv</literal> which adds all the executables made available by gems in the gemset, which can mean e.g. <command>rspec</command> or <command>rake</command> in unpredicable versions available from various packages.

unpredictable versions
