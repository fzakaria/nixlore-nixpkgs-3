From: "nihilx7e3" <nihilx7e3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Sun, 19 Feb 2017 01:40:10 +0000
Message-ID: <22760.c280888885@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-280888885
X-GitHub-Login: nihilx7e3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar When I ran this, the terminal output `[1]    15711 abort      strace -e trace=file VirtualBox 2> /tmp/trace.log`

[It did succeed in generating a log, as shown here,](http://pastebin.com/R0XtSgEu) however the log  just shows VirtualBox failing to execute due to the SUID assertion failing, which I'm assuming is not supposed to happen. 

Of course, Virtualbox still executes fine normally, albeit with this bug still in effect.
