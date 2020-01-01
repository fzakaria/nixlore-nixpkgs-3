From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt needs update to 5.14 and more maintainers
Date: Wed, 01 Jan 2020 01:48:12 +0000
Message-ID: <74355.c570013456@nixpkgs.nixlore.dev>
In-Reply-To: <74355@nixpkgs.nixlore.dev>
References: <74355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74355#issuecomment-570013456
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed [5.14](http://download.qt.io/official_releases/qt/5.14/5.14.0) is also out now. I would be glad to help package a newer version. It appears we may need to expand in the *insufficient* [readme](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/qt-5).

dtzWill@f43e0983c034eb2b7fc79d0939c8957fd130fbdb, it appears patches were generated for qtbase with no documentation explaining how those patches were generated or how to remake them for new versions. Did you use a script? Considering sharing your thought process. 

@ttuegel, The patched modules appear to be out of date. Are you still hosting the patched qt5 modules? I only checked out your fork of qtbase, but the version was only up to 5.9 leaving me curious how we got patches generated for newer versions?
