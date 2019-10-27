From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos manual: releases workflow improvements
Date: Sun, 27 Oct 2019 12:32:17 +0000
Message-ID: <45957.rc339340199@nixpkgs.nixlore.dev>
In-Reply-To: <45957.patch.be6e0bf5c397@nixpkgs.nixlore.dev>
References: <45957@nixpkgs.nixlore.dev> <45957.patch.be6e0bf5c397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45957#discussion_r339340199
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -169,8 +169,8 @@
>      </listitem>
>      <listitem>
>       <para>
> -      Change <literal>stableBranch</literal> to true and wait for channel to
> -      update.
> +      Change <literal>stableBranch</literal> to true in Hydra and wait for

```suggestion
      Change <literal>stableBranch</literal> to <literal>true</literal> in Hydra and wait for
```
