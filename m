From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: unable to use/display desktop icons
Date: Sat, 08 Sep 2018 07:40:41 +0000
Message-ID: <27562.c419620730@nixpkgs.nixlore.dev>
In-Reply-To: <27562@nixpkgs.nixlore.dev>
References: <27562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27562#issuecomment-419620730
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My desktop icons disappeared after upgrading NixOS from 18.03 to 18.09.

Probably this is because they are supposed to be [removed in GNOME 3.28](https://www.reddit.com/r/linux/comments/7oa732).  But they still work in Ubuntu with GNOME 3.28.

I've found a [desktop-icons](https://extensions.gnome.org/extension/1465/desktop-icons/) extension that seems to work with NixOS.

I just wonder why NixOS and Ubuntu behave differently with GNOME 3.28.
