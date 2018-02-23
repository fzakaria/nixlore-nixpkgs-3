From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Fri, 23 Feb 2018 07:13:35 +0000
Message-ID: <34957.c367929126@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367929126
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which means that the config file from my home directory is used. So we can't count on the config file being global. I think to correctly locate the config we'd pretty much have to implement the whole xdg logic.

Referring to ```%h/.config/syncthing/config.xml``` in the context of a systemd unit should refer to the right file. But I'm learning towards @fpletz's suggestion here - this way there are no surprises.
