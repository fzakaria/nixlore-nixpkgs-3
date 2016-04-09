From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Sat, 09 Apr 2016 00:02:51 +0000
Message-ID: <14540.c207654065@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-207654065
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to add `rencode` to [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/X11/xpra/default.nix#L32). When I tried to run command that you tested then it crashed my X session. I'm not sure how xpra is supposed to work, so I don't know if this fixed it or more is needed.
