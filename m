From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Wed, 22 Jan 2020 12:48:21 +0000
Message-ID: <77494.rc369539638@nixpkgs.nixlore.dev>
In-Reply-To: <77494.rc365650032@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev> <77494.rc365650032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#discussion_r369539638
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -70,8 +70,8 @@ in buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace src/ocrmypdf/leptonica.py \

Thank you so much for doing this! It would have taken me a long time to figure it out. I tested it earlier and it worked. (I don't think you've changed it since then I think it was last night) The only thing I would change is I prefer that packages use what nixpkgs-fmt says but that's extra work for you and I don't mind doing it the next time I update it. (in general I wish everyone would start doing it too it helps a lot! so maybe consider it in other packages too if you don't do it already ;D )
