From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Mon, 12 Aug 2019 18:34:01 +0000
Message-ID: <66338.rc313067930@nixpkgs.nixlore.dev>
In-Reply-To: <66338.rc313067538@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.rc313067538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r313067930
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -33,6 +33,12 @@
>       PHP 7.1 is no longer supported due to upstream not supporting this version for the entire lifecycle of the 19.09 release.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The installer now uses a less privileged <literal>nixos</literal> user whereas before we logged in as root.

I drop "less privileged" because they're not actually less privileged.~, and saying it is might lead to questions about well how do I do the thing then.~
