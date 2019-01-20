From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Sun, 20 Jan 2019 21:58:18 +0000
Message-ID: <53695.c455906390@nixpkgs.nixlore.dev>
In-Reply-To: <53695@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#issuecomment-455906390
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on packaging `gnome-screensaver`. While I do that, what do you think about opinionatedly replacing `gnome-screensaver` with `xscreensaver`? `gnome-screensaver` is deprecated and seems to need a lot of patches to get it to work properly (at least on Ubuntu). [This](https://ubuntuforums.org/showthread.php?t=1865593&s=1c7f28c50a3f258e1d3404e41f098a0b&p=11418175#post11418175) shows how it's possible to do it.
