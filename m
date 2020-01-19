From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Sun, 19 Jan 2020 15:40:02 +0000
Message-ID: <77494.rc368302895@nixpkgs.nixlore.dev>
In-Reply-To: <77494.rc365650032@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev> <77494.rc365650032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#discussion_r368302895
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -70,8 +70,8 @@ in buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace src/ocrmypdf/leptonica.py \

@dtzWill poke ;-)
