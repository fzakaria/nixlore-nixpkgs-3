From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: mark as broken
Date: Sat, 08 Sep 2018 14:27:16 +0000
Message-ID: <46369.rc216131829@nixpkgs.nixlore.dev>
In-Reply-To: <46369.patch.de6544b50e53@nixpkgs.nixlore.dev>
References: <46369@nixpkgs.nixlore.dev> <46369.patch.de6544b50e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46369#discussion_r216131829
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdf2htmlEX/default.nix b/pkgs/tools/typesetting/pdf2htmlEX/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license     = licenses.gpl3Plus;
>      maintainers = [ maintainers.taktoa ];
>      platforms   = with platforms; linux;
> +    broken      = true; # 2018-09-08

Would you mind adding the information from the issue description (link to upstream issue and AUR commit, no longer maintained) as a comment?
