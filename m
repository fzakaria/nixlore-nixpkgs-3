From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide a working pygmentex executable
Date: Mon, 16 Dec 2019 00:57:05 +0000
Message-ID: <75730.rc358021401@nixpkgs.nixlore.dev>
In-Reply-To: <75730.patch.dfc9845838ee@nixpkgs.nixlore.dev>
References: <75730@nixpkgs.nixlore.dev> <75730.patch.dfc9845838ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75730#discussion_r358021401
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -333,6 +333,7 @@ mapAliases ({
>    ppl-address-book = throw "deprecated in 2019-05-02: abandoned by upstream.";
>    processing3 = processing; # added 2019-08-16
>    procps-ng = procps; # added 2018-06-08
> +  pygmentex = texlive.bin.pygmentex; # added 2019-12-15

This does not cover the use case introduced in #56063. Is that ok?
