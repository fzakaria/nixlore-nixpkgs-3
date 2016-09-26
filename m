From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 14:43:15 +0000
Message-ID: <18972.rc80490782@nixpkgs.nixlore.dev>
In-Reply-To: <18972.rc80447772@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.rc80447772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80490782
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +</screen>
> +      </listitem>
> +    </itemizedlist>
> +  </listitem>
> +  <listitem><para>Running every binary.</para></listitem>
> +  <listitem><para>Checking that the packages using the updated package are building fine.</para>
> +<screen>
> +TODO: add commands

I never heard about `postInstallCheck` but I am very curious about it :) (couldn't find any relevant reference in the nixpkgs manual or nixpkgs tree)

Do you have an example of how it could be used to improve the test consistency?
It seems to be worth adding some instructions about it in this chapter and in nixpkgs manual.
