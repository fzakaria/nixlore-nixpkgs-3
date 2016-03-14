From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrandrHeads could use an option to designate primary monitor
Date: Mon, 14 Mar 2016 06:53:20 +0000
Message-ID: <7463.c196170956@nixpkgs.nixlore.dev>
In-Reply-To: <7463@nixpkgs.nixlore.dev>
References: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463#issuecomment-196170956
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Does that actually choose the first monitor listed in `xrandrHeads`?

Also this option is necessary so that XMonad doesn't get confused with `Super + {w,e,r}` and also controlling where `xmobar` puts the status bar.
