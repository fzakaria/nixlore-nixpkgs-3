From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Wed, 22 Jan 2020 00:18:45 +0000
Message-ID: <77494.rc369313517@nixpkgs.nixlore.dev>
In-Reply-To: <77494.rc365650032@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev> <77494.rc365650032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#discussion_r369313517
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -70,8 +70,8 @@ in buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace src/ocrmypdf/leptonica.py \

Sorry for delay! Good idea, should be good now.  And picked up another version bump while at it :).
