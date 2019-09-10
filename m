From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 01:21:49 +0000
Message-ID: <68020.rc322517621@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.42117ad169ec@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.42117ad169ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322517621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/xmlformat.conf b/pkgs/tools/misc/nix-doc-tools/xmlformat.conf
> @@ -0,0 +1,73 @@
> [...]
> +
> +#
> +para abstract
> +  format       block
> +  entry-break  1
> +  exit-break   1
> +  normalize    yes
> +  wrap-length  79

Can we drop this line? See #68181
