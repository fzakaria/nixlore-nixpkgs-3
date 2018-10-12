From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Fri, 12 Oct 2018 21:03:36 +0000
Message-ID: <23562.c429461593@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-429461593
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, `nix-shell -p qtcreator qt5Full [gnumake gcc gdb cmake]` gives a working IDE.

Just as I'm running into this myself right now: Did QtCreator find the Qt environment and qmake by itself or was something else necessary?
In my case, it can  not find Qt and qmake in the path.
