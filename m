From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 22:06:40 +0000
Message-ID: <9522.c136056317@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-136056317
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have a private branch where all the Qt and KDE stuff is totally pure and this isn't an issue anymore. It also solves the problem of running Qt/KDE stuff outside KDE or off NixOS. Unfortunately, it's also my Qt 5.5 branch, so it won't get backported to 15.09, but it will be in master soon.
