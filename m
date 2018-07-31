From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add darwin installCheckTarget example
Date: Tue, 31 Jul 2018 23:19:45 +0000
Message-ID: <44248.rc206713522@nixpkgs.nixlore.dev>
In-Reply-To: <44248.patch.61a1b20d2313@nixpkgs.nixlore.dev>
References: <44248@nixpkgs.nixlore.dev> <44248.patch.61a1b20d2313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44248#discussion_r206713522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/platform-notes.xml b/doc/platform-notes.xml
> @@ -46,6 +47,36 @@
> [...]
>     </listitem>
> +
> +   <listitem>
> +    <para>
> +     The fact that libraries are liked using the absolute paths of their final
> +     installation target can, even tho the <literal>install_name</literal> like
> +     mentioned above is set correctly, sometimes cause problems when running
> +     tests.

This sentence has some spelling issues:
Let me rephrase:
```
Even so libraries are linked using absolute paths and resolved via their <literal>install_name</literal> on darwin, running tests can cause problems.
```
