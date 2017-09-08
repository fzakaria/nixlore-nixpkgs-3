From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vdirsyncer (+ one dep), khard
Date: Fri, 08 Sep 2017 08:53:28 +0000
Message-ID: <29107.rc137740821@nixpkgs.nixlore.dev>
In-Reply-To: <29107.patch.29fb80d05633@nixpkgs.nixlore.dev>
References: <29107@nixpkgs.nixlore.dev> <29107.patch.29fb80d05633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29107#discussion_r137740821
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2772,12 +2772,12 @@ in {
>    };
>  
>    click-log = buildPythonPackage rec {

While you're at it, please move this expression to a separate file in `python-modules/`
