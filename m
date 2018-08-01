From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add darwin installCheckTarget example
Date: Wed, 01 Aug 2018 18:37:22 +0000
Message-ID: <44248.rc206988102@nixpkgs.nixlore.dev>
In-Reply-To: <44248.rc206714334@nixpkgs.nixlore.dev>
References: <44248@nixpkgs.nixlore.dev> <44248.rc206714334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44248#discussion_r206988102
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/platform-notes.xml b/doc/platform-notes.xml
> @@ -46,6 +47,36 @@
> [...]
> +     Reason: image not found
> +     ./tests/jqtest: line 5: 75779 Abort trap: 6
> +    </computeroutput>
> +    <para>
> +     This can usually be solved by running the tests after the
> +     <varname>installPhase</varname> or alternatively by using
> +     <varname>DYLD_LIBRARY_PATH</varname>. More information about this variable
> +     can be found in <command>man dyld</command>.

Ah nice, I was wondering about that but didn't find an example.
