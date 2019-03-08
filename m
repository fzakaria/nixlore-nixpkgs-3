From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Fri, 08 Mar 2019 18:55:20 +0000
Message-ID: <56050.rc263889872@nixpkgs.nixlore.dev>
In-Reply-To: <56050.rc263216342@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.rc263216342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r263889872
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-qt/rtmidipath.patch b/pkgs/applications/audio/csound/csound-qt/rtmidipath.patch
> @@ -3,15 +3,15 @@ index e5e0c896..9a9fa513 100644
>  --- a/src/src.pri
>  +++ b/src/src.pri
>  @@ -155,9 +155,9 @@ pythonqt {
> -         "src/pyqcsobject.cpp"

I got a weird error. That was only solved by changing the newline chars. Maybe it was because two types of newline chars weren't accepted in some part of the build process.
