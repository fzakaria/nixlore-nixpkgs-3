From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: planner: use python3
Date: Tue, 04 Aug 2020 11:33:39 +0000
Message-ID: <74949.c668542929@nixpkgs.nixlore.dev>
In-Reply-To: <74949@nixpkgs.nixlore.dev>
References: <74949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74949#issuecomment-668542929
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>PyGTK will be phased out with the transition to GTK+ version 3 and be replaced with PyGObject

https://en.wikipedia.org/wiki/PyGTK

Here is an issue of upstream: https://gitlab.gnome.org/GNOME/planner/-/issues/1

So we can just wait for that and continue to use python2 or just remove the package.
