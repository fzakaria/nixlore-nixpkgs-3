From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login with dropbox-cli
Date: Fri, 17 Nov 2017 17:50:28 +0000
Message-ID: <31667.c345314842@nixpkgs.nixlore.dev>
In-Reply-To: <31667@nixpkgs.nixlore.dev>
References: <31667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31667#issuecomment-345314842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Right-click it openes always a menu but when I click on "Sign in" nothing happens.

That's weird: here it does nothing if I right-click, but it opens a menu if I left-click...

By the way, this error:

```
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```

is fixed in 18cc8d482dab52e7833c69e83f484e4b14218a1a. I don't think that has anything to do with your problem, though.
