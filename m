From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add, to Firefox, a bookmark to a free web IRC client
Date: Fri, 14 Dec 2018 15:22:55 +0000
Message-ID: <52060.c447357136@nixpkgs.nixlore.dev>
In-Reply-To: <52060@nixpkgs.nixlore.dev>
References: <52060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52060#issuecomment-447357136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like a good idea but adding a bookmark might be difficult (they are stored in SQLite database IIRC). We might add a desktop file with the link [like the one for manual](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix) (though I would suggest to use `makeDesktopItem` instead of writing the desktop file manually). http://webchat.freenode.net/?channels=%23nixos sounds like a good target.
