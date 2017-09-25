From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add pgadmin4
Date: Mon, 25 Sep 2017 12:20:52 +0000
Message-ID: <29770.c331863819@nixpkgs.nixlore.dev>
In-Reply-To: <29770@nixpkgs.nixlore.dev>
References: <29770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29770#issuecomment-331863819
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not so easy as you may think. I've tried in the past to integrate pgadmin4 in our nixpkgs, but failed mostly on the fact that we can't provide self-contained qt-apps as pgadmin4 is one. This is not a technical limitation but rather a bunch of work to make the qt-5 dependencies to provide this feature under nixos, too.

**Disclaimer:** My trials took place over a year ago with qt-5.6 on darwin only. We are currently on qt-5.9 and i am maybe missing any major overhaul since.
