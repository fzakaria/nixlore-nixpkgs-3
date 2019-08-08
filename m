From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: add note about wrapQtAppsHook ignoring scripts
Date: Thu, 08 Aug 2019 17:25:25 +0000
Message-ID: <66325.rc312153477@nixpkgs.nixlore.dev>
In-Reply-To: <66325.rc312043986@nixpkgs.nixlore.dev>
References: <66325@nixpkgs.nixlore.dev> <66325.rc312043986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66325#discussion_r312153477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
> @@ -113,6 +113,16 @@ mkDerivation {
>  </programlisting>
>   </para>
> 
> + <note>
> +  <para>
> +    <literal>wrapQtAppsHook</literal> ignores files that are not ELF

it's still accurate terms, if they are unsure, they can look it up with good SEO (high accuracy about what ELF binaries are).

For non-experts, i think the `(for example, scripts)` is relatable enough to give them all the context they need
