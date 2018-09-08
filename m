From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: mark as broken
Date: Sat, 08 Sep 2018 17:10:05 +0000
Message-ID: <46369.rc216135635@nixpkgs.nixlore.dev>
In-Reply-To: <46369.rc216131829@nixpkgs.nixlore.dev>
References: <46369@nixpkgs.nixlore.dev> <46369.rc216131829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46369#discussion_r216135635
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdf2htmlEX/default.nix b/pkgs/tools/typesetting/pdf2htmlEX/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license     = licenses.gpl3Plus;
>      maintainers = [ maintainers.taktoa ];
>      platforms   = with platforms; linux;
> +    broken      = true; # 2018-09-08

honest question: isn't it sufficient to write it into the commit message (which is what I usually do) or do you prefer the information as code comment as well?:)
