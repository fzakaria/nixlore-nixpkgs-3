From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Wed, 21 Dec 2016 22:59:08 +0000
Message-ID: <21345.c268666221@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268666221
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my humble opinion (again, I'm not even using KDE!) but although all those options seem bad, I'd go with -1 instead of _status quo_ -- disk space is much cheaper than our time that we spend waiting applications to load. 400 MB is bad but not _as_ bad, and (as I've already mentioned in another comment) times would be much, much worse for people with spinning drives.

EDIT: disclaimer: I've tested times in a VM with an SDD, so 9P was involved -- this is entirely unscientific. I waited for a minute (also entirely subjective) but maybe it's because of VM, and on host machines times are better.
