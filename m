From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Sun, 12 Apr 2020 13:43:26 +0000
Message-ID: <85076.rc407200208@nixpkgs.nixlore.dev>
In-Reply-To: <85076.rc407199741@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev> <85076.rc407199741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#discussion_r407200208
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5711,7 +5711,7 @@ in
>    padthv1 = libsForQt5.callPackage ../applications/audio/padthv1 { };
>  
>    page = callPackage ../tools/misc/page { };
> -

No, it's fine. Trailings spaces shouldn't have been there in the first place
