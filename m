From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Tue, 31 Mar 2020 16:51:50 +0000
Message-ID: <62864.c606747123@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-606747123
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith I would have, but turns out our module is way different from what's in here, for some reason (I could have sworn we took this, at some point in the past… was this completely rewritten?).

Also, the package we have is literally exactly what's in here, except the generate.sh says nodejs_12  instead of 10.
