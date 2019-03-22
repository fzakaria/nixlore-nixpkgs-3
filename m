From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Fri, 22 Mar 2019 22:39:50 +0000
Message-ID: <57988.rc268359923@nixpkgs.nixlore.dev>
In-Reply-To: <57988.rc268357779@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.rc268357779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r268359923
X-GitHub-Login: lopsided98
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

Well, even though that is technically true, there is really no reason to use it with Python 2, so I might as well remove that to make it less confusing.
