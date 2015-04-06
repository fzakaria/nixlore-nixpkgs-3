From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix 2.8.x is out of support since Feb/2015
Date: Mon, 06 Apr 2015 15:00:34 +0000
Message-ID: <7205.c90091647@nixpkgs.nixlore.dev>
In-Reply-To: <7205@nixpkgs.nixlore.dev>
References: <7205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7205#issuecomment-90091647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've mentioned 2.11.x as there already was commit, but 2.9.x would be just fine too IMHO :-)
And 2.10.x would be SSD friendly :)

It's good to gather some more feedback though.
Preliminary we can look at Debian, they've got postfix 2.9.x in stable (wheezy) and in couple of weeks they will have postfix 2.11.x in stable (jessie)
https://packages.debian.org/search?keywords=postfix

Also, based on http://www.postfix.org/announcements.html every postfix <2.11.x is a legacy release since Jan/2014
