From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Wed, 27 Nov 2019 19:13:10 +0000
Message-ID: <74295.c559217359@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559217359
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to leave some of my research on the remaining packages here:
* ocropus has a fork kraken that supports python3
there's also a wip PR:
https://github.com/tmbdev/ocropy/pull/319

~pmenu has no activity of a python3 port~
~https://gitlab.com/o9000/pmenu cc @romildo~

~xdgmenumaker supports python3~
~https://github.com/gapan/xdgmenumaker#about cc @romildo~

* problematic claws mail python2 plugins
For the foreseeable future, python3 gtk won't be supported unless claws is ported to gtk3.
https://www.thewildbeast.co.uk/claws-mail/bugzilla/show_bug.cgi?id=4271
Taking no action as it's optional off by default.

* is nicotine-plus abandoned?
there's an issue upstream. https://github.com/Nicotine-Plus/nicotine-plus/issues/99.
Package was added 10 months ago.

* screenkey is missing python3 support
https://gitlab.com/wavexx/screenkey/issues/3.

* keybinder is likely obsolete to keybinder3?
[Keybinder doesn't appear to touch python anymore](https://github.com/kupferlauncher/keybinder/blob/04ae06724d914c7d4fec6a2723edf9c6320ec502/NEWS)

~libappindicator~
~Remove python completely~
~https://src.fedoraproject.org/rpms/libappindicator/blob/master/f/nopython.patch~

~mpdris2 has python3 support~
~cc @pjones~ 

* gpsd has python3 support https://gitlab.com/gpsd/gpsd needs update.
cc  @bjornfor @rasendubi

* solfege has python3 support https://sourceforge.net/projects/solfege/ (it's in the description)
cc @bjornfor
