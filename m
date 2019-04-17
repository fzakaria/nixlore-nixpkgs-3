From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: Add mutter keybindings
Date: Wed, 17 Apr 2019 17:38:18 +0000
Message-ID: <59765.c484190004@nixpkgs.nixlore.dev>
In-Reply-To: <59765@nixpkgs.nixlore.dev>
References: <59765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59765#issuecomment-484190004
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does pantheon use gsc? Since it uses an older mutter that could be problem, though the newer schema is probably fine. 

They have [`switchboard-plug-keyboard`](https://github.com/elementary/switchboard-plug-keyboard) and use similar schemas
* https://github.com/elementary/switchboard-plug-keyboard/blob/master/src/Shortcuts/Settings.vala#L33

Annoying part is that they're plugins so I can't really wrap anything.
Wasn't following this issue though.
