From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Thu, 04 Jun 2020 21:10:22 +0000
Message-ID: <75389.rc435550834@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.429b7a702696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r435550834
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -99,7 +99,7 @@ xlink:href="https://nixos.org/nixpkgs/manual/#sec-package-naming">
>    <para>
>     As an example, we will take the case of display managers. There is a central
>     display manager module for generic display manager options and a module file
> -   per display manager backend (sddm, gdm ...).
> +   per display manager backend (slim, sddm, gdm ...).
>    </para>

Putting slim first makes it seem like the first one users should try, whereas slim is a very leftfield alternative
