From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Fri, 22 Mar 2019 22:41:26 +0000
Message-ID: <57988.rc268360167@nixpkgs.nixlore.dev>
In-Reply-To: <57988.rc268357779@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.rc268357779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r268360167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -42,6 +42,29 @@
> [...]
> +   When upgrading from a previous release, please be aware of the following
> +   incompatible changes:
> +  </para>
> +
> +  <itemizedlist>
> +   <listitem>
> +    <para>
> +     Buildbot master no longer supports Python 2, as support was dropped

> so I might as well remove that to make it less confusing

Either that or use "build master" as it's called on http://buildbot.net/.
