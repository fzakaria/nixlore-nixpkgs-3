From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 16:13:50 +0000
Message-ID: <15531.c225445774@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225445774
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `wrapGAppsHook` is pretty nice and exactly what should be used for all of the gnome-packages. Thanks for bringing it to my attention :-)
