From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sat, 28 Oct 2017 16:33:47 +0000
Message-ID: <21439.c340203331@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340203331
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm also encountering this problem: After runing nixos-rebuild switch, I end up with a blinking cursor, but being unable to switch to a tty. I managed to get a console login using sysrq+{r,e} and my graphical session back by loging in and restarting display-manager.service
