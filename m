From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Mon, 13 Jan 2020 05:21:06 +0000
Message-ID: <77494.rc365650032@nixpkgs.nixlore.dev>
In-Reply-To: <77494.patch.61381b2f883c@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev> <77494.patch.61381b2f883c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#discussion_r365650032
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -70,8 +70,8 @@ in buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace src/ocrmypdf/leptonica.py \

@dtzWill can this be a patch adding a placeholder (similar to here https://github.com/NixOS/nixpkgs/pull/77527/files), and a `substituteAll` to make it more resilient?
