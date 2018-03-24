From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Unstable 3.3 -> 3.4 & reenable wineStaging
Date: Sat, 24 Mar 2018 21:19:18 +0000
Message-ID: <37743.rc176920399@nixpkgs.nixlore.dev>
In-Reply-To: <37743.patch.f8f067d62727@nixpkgs.nixlore.dev>
References: <37743@nixpkgs.nixlore.dev> <37743.patch.f8f067d62727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37743#discussion_r176920399
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -50,7 +50,7 @@ in rec {
>      inherit (unstable) version;
>      # FIXME update winestaging sources, when 3.3 is released

I suppose these FIXME lines can go now as well?
