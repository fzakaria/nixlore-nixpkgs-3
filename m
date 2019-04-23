From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 15:25:02 +0000
Message-ID: <60082.c485851550@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485851550
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that unlock and resume works without external displays.
> 
> When trying to unlock, the display still remains dark. I have to go to a tty and back to tty 7, multiple times.
> 
> Same when bootet without external displays.
> 
> Now i saw the "This session is locked" when i go back to tty 7, some seconds later i get the login screen.

That sounds exactly like https://github.com/the-cavalry/light-locker/issues/138
so an issue with light-locker (probably a regression from GNOME 3.30?).

Edit: sounds like light-locker can't switch back to the greeter properly
