From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Thu, 14 Sep 2017 11:18:03 +0000
Message-ID: <29355.c329451813@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-329451813
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like that the issues I experience stem from the terminal used, I have no issues with `xterm` but with `alacritty` everything is distorted. Also running `bmon` and `atop` together with the terminal at the same revision (`nix-shell -p xterm atop`) presents no visual errors. Strange.
