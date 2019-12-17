From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: "See also configuration.nix manpage" in nixos-option manpage
Date: Tue, 17 Dec 2019 17:06:38 +0000
Message-ID: <75787.rc358916306@nixpkgs.nixlore.dev>
In-Reply-To: <75787.patch.55eb76a783fc@nixpkgs.nixlore.dev>
References: <75787@nixpkgs.nixlore.dev> <75787.patch.55eb76a783fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75787#discussion_r358916306
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-option.xml b/nixos/doc/manual/man-nixos-option.xml
> @@ -119,4 +119,8 @@ Defined by:
>     bug, please report to Nicolas Pierron.
>    </para>
>   </refsection>
> + <refsection>
> +   <title>See also</title>
> +   <para>configuration.nix (5)</para>

IIRC docbook has its own syntax for referencing man pages: https://tdg.docbook.org/tdg/4.5/manvolnum.html
