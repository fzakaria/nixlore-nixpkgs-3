From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 16 Sep 2017 06:27:33 +0000
Message-ID: <29290.c329949554@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-329949554
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought so. :confused:

Anyway, by the way, are you sure that `/path/to/.Xmodmap` exists? Because if not, it may just be that the `displayManager.sessionCommands` are not being completed. But then if that was the case, xterm should not be starting.. so I'm unfortunately out of ideas of what it could be, sorry. :disappointed:
