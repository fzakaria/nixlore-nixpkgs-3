From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: Fix qt4 build
Date: Wed, 23 Oct 2019 15:32:05 +0000
Message-ID: <71646.c545502002@nixpkgs.nixlore.dev>
In-Reply-To: <71646@nixpkgs.nixlore.dev>
References: <71646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71646#issuecomment-545502002
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that long ago (about 2 weeks I guess) I had a branch ready to backport qgis bump to release-19.09 with its dependencies. I did not push it since qscintilla-qt4 build was not merged into master yet, but it was working fine. 

Could https://github.com/NixOS/nixpkgs/pull/71641 solve your issue ? From a station where I cannot test the builds, it looks like it solves your problem.

If not, I’ll have a look next week (I cannot do it before, I am running on a quite limited internet connection that does not allow me to download the build dependencies)
