From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Tue, 17 Mar 2020 08:39:45 +0000
Message-ID: <82317.rc393517439@nixpkgs.nixlore.dev>
In-Reply-To: <82317.rc392543423@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev> <82317.rc392543423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#discussion_r393517439
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -223,11 +223,6 @@ in stdenv.mkDerivation {
>      # I'm guessing there is a thing waiting to time out
>      doCheck = false;
>  
> -    postPatch = ''
> -      substituteInPlace xbmc/platform/linux/LinuxTimezone.cpp \
> -        --replace 'usr/share/zoneinfo' 'etc/zoneinfo'
> -    '';
> -

@cpages yes, sorry my bad... I removed the wrong patch... not I fixed it
