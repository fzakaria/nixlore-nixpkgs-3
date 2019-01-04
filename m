From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Fri, 04 Jan 2019 08:15:35 +0000
Message-ID: <53110.c451380406@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-451380406
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's worth double checking that you've turned on tracking for the relevant directories, either through Settings -> Search -> gear at the bottom right.

All switches are turned on. The gear at the bottom right is here, but disabled.

> Or doing something like this `dconf write /org/freedesktop/tracker/miner/files/index-recursive-directories ['&PICTURES', '&DOCUMENTS', '&MUSIC']`

~~~
error: 1:expected value

Usage:
  dconf write KEY VALUE 

Write a new value to a key

Arguments:
  KEY         A key path (starting, but not ending with '/')
  VALUE       The value to write (in GVariant format)
~~~
