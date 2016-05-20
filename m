From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 is not working with qt55 applications
Date: Fri, 20 May 2016 12:09:56 +0000
Message-ID: <15569.c220589183@nixpkgs.nixlore.dev>
In-Reply-To: <15569@nixpkgs.nixlore.dev>
References: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220589183
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fcitx-qt5` should be added to [`qt5LibsFun`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8755) so there will be a version for each Qt 5 version: `qt55.fcitx-qt5`, `qt56.fcitx-qt5`, etc. Unfortunately, it will not be possible at this time to use both versions at once in different applications due to #15498.
