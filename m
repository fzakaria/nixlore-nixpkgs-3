From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv can't find socket.url
Date: Sun, 06 Apr 2014 23:05:08 +0000
Message-ID: <1949.c39686279@nixpkgs.nixlore.dev>
In-Reply-To: <1949@nixpkgs.nixlore.dev>
References: <1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1949#issuecomment-39686279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that on AUR by googling: 

https://aur.archlinux.org/packages/mpv-git/ (timofonic commentary)
The solution given there is just "install lua-sockets". 

https://trac.macports.org/ticket/42520 
Here they do a more intense research about the problem, and identify a 'bug' on lua side.
The solution is a hack: a forced copy-paste.

Maybe we need to do some update on lua, or quvi, I don't know. But it is not a mpv issue, unhappily :(
