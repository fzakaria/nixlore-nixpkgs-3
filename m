From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:34:25 +0000
Message-ID: <22764.rc102603117@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102603117
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,48 @@
> [...]
> +        xmlns:xlink="http://www.w3.org/1999/xlink"
> +        xmlns:xi="http://www.w3.org/2001/XInclude"
> +        version="5.0"
> +        xml:id="sec-replace-modules">
> +
> +<title>Replace Modules</title>
> +
> +<para>It's also possible to disable modules, removing the option

nit: Avoid starting new paragraph with `It`, maybe use the passive form.  I suggest reading the current documentation and try to mimic the current style to write these paragraph the same way.
