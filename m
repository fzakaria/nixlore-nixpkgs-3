From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos manual: releases workflow improvements
Date: Sun, 27 Oct 2019 12:33:08 +0000
Message-ID: <45957.rc339340239@nixpkgs.nixlore.dev>
In-Reply-To: <45957.patch.be6e0bf5c397@nixpkgs.nixlore.dev>
References: <45957@nixpkgs.nixlore.dev> <45957.patch.be6e0bf5c397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45957#discussion_r339340239
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -212,7 +214,8 @@
>      </listitem>
>      <listitem>
>       <para>
> -      Send an email to nix-dev to announce the release with above information.
> +      Create a new topic on <link xlink:href="https://discourse.nixos.org/">the
> +      Discourse instance</link> to announce the release with above information.

```suggestion
      Discourse instance</link> to announce the release with the above information.
```
