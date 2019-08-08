From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: add note about wrapQtAppsHook ignoring scripts
Date: Thu, 08 Aug 2019 16:56:43 +0000
Message-ID: <66325.rc312141183@nixpkgs.nixlore.dev>
In-Reply-To: <66325.rc312043986@nixpkgs.nixlore.dev>
References: <66325@nixpkgs.nixlore.dev> <66325.rc312043986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66325#discussion_r312141183
X-GitHub-Login: worldofpeace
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

I switched it to `non-ELF executables` but I don't think we should just make it one sentence.
Usually really terse sentences like that are glazed over by non-experts.
