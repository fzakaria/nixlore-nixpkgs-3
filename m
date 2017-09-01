From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Fri, 01 Sep 2017 05:04:15 +0000
Message-ID: <28796.c326488590@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#issuecomment-326488590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notmuch explicitly requested glib:

```
*** Error: The dependencies of notmuch could not be satisfied. You will
need to install the following packages before being able to compile
notmuch:

  GMime 2.6 library >= 2.6.7
(including development files such as headers)
  http://spruce.sourceforge.net/gmime/

  Glib library >= 2.22 (including development
      files such as headers)
  http://ftp.gnome.org/pub/gnome/sources/glib/
```

So I added it.
