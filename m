From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: add note about wrapQtAppsHook ignoring scripts
Date: Thu, 08 Aug 2019 14:58:51 +0000
Message-ID: <66325.rc312084005@nixpkgs.nixlore.dev>
In-Reply-To: <66325.rc312043986@nixpkgs.nixlore.dev>
References: <66325@nixpkgs.nixlore.dev> <66325.rc312043986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66325#discussion_r312084005
X-GitHub-Login: ttuegel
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

Let's say "non-ELF executables (for example, scripts)": that presents all the technical information an expert needs, but it also presents the information that a non-expert most likely needs (that their script is intentionally not wrapped).
