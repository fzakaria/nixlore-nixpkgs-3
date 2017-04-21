From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Fri, 21 Apr 2017 22:39:04 +0000
Message-ID: <25099.rc112788844@nixpkgs.nixlore.dev>
In-Reply-To: <25099.patch.863d79b36446@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.patch.863d79b36446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112788844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -167,6 +167,11 @@
>        Because of this, a best-of-both-worlds solution is in the works with no splicing or explicit access of <varname>buildPackages</varname> needed.
>        For now, feel free to use either method.
>      </para>
> +    <note><para>
> +      There is also a "backlink" <varname>__targetPackages</varname>, yielding a package set which whose <varname>buildPackages</varname> is the current package set.

"which whose" is a little awkward... I'm not sure what to use but I think just using one of those words is enough.
