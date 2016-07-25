From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Mon, 25 Jul 2016 15:30:30 +0000
Message-ID: <15498.c234988642@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-234988642
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, qt56.fcitx-qt5 doesn't work with qutebrowser, calibre and probably other applications using PyQt.

Of course not, because nothing ever works the way it's supposed to. :frowning:

Please open a new issue about making input method plugins co-installable. I will see about patching the fcitx builder. We don't want to revert that commit.
