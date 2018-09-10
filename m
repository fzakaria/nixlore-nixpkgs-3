From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: mark as broken
Date: Mon, 10 Sep 2018 11:50:02 +0000
Message-ID: <46369.rc216292205@nixpkgs.nixlore.dev>
In-Reply-To: <46369.rc216131829@nixpkgs.nixlore.dev>
References: <46369@nixpkgs.nixlore.dev> <46369.rc216131829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46369#discussion_r216292205
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdf2htmlEX/default.nix b/pkgs/tools/typesetting/pdf2htmlEX/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license     = licenses.gpl3Plus;
>      maintainers = [ maintainers.taktoa ];
>      platforms   = with platforms; linux;
> +    broken      = true; # 2018-09-08

Unlikely to happen for broken status, because the next change will hopefully remove the broken attribute again.
