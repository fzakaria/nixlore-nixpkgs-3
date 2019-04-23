From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 15:53:02 +0000
Message-ID: <60082.c485863669@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485863669
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>so an issue with light-locker (probably a regression from GNOME 3.30?).

in gnome on NixOS 18.09 i had no issues with locking (with GDM! with lightdm locking probably still don't work). but with Xfce earlier, that's why i switched to gnome...  https://github.com/NixOS/nixpkgs/issues/38493 (Xfce uses xflock4)

>That sounds exactly like the-cavalry/light-locker#138

yes, except

> I get a message that the screen is locked and I get redirected to unlock in a few seconds but that never happens

i got the login screen in about 2 seconds
