From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: 1.4.7 -> 1.4.9
Date: Mon, 23 Sep 2019 04:26:44 +0000
Message-ID: <69067.rc326946182@nixpkgs.nixlore.dev>
In-Reply-To: <69067.rc326936159@nixpkgs.nixlore.dev>
References: <69067@nixpkgs.nixlore.dev> <69067.rc326936159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69067#discussion_r326946182
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -158,16 +167,7 @@ in pythonPackages.buildPythonApplication rec {
>    ];
>  
>    patches = [
> -    ./replaygain-default-bs1770gain.patch

No reason. My bad. For some reason I thought it was like the "Fix Python 3.7 compatibility" patch that was now included upstream.
