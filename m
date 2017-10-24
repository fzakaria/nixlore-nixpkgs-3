From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] documentation: cross-compilation - partial rewrite
Date: Tue, 24 Oct 2017 19:23:58 +0000
Message-ID: <29418.rc146666552@nixpkgs.nixlore.dev>
In-Reply-To: <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
References: <29418@nixpkgs.nixlore.dev> <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29418#discussion_r146666552
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -52,30 +52,33 @@
>        <varlistentry>
>          <term><varname>hostPlatform</varname></term>
>          <listitem><para>
> -          The "host platform" is the platform on which a package is run.
> +          The "host platform" is the platform on which a package is to be run.

How about "will be run"?
