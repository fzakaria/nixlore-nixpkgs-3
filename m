From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some documentation for texlive
Date: Sat, 07 Dec 2019 11:25:20 +0000
Message-ID: <74519.rc355116683@nixpkgs.nixlore.dev>
In-Reply-To: <74519.rc352304185@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev> <74519.rc352304185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519#discussion_r355116683
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
> @@ -59,6 +59,27 @@ nix-repl> texlive.collection-<TAB>
>    </itemizedlist>
>   </section>
> 
> + <section xml:id="sec-language-texlive-custom-packages">
> +  <title>Custom packages</title>
> +  <para>
> +    You may find that you need to add your own package to the combination. This is currently not handled in a user-friendly way by the combine function. Here is a hackish way to do it, as an example:

Do you have a suggestion for a sentence? (this one already seem neutral to me)
