From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adom-1.20 (rogue-like game)
Date: Sun, 17 Aug 2014 15:33:36 +0000
Message-ID: <3301.c52424953@nixpkgs.nixlore.dev>
In-Reply-To: <3301@nixpkgs.nixlore.dev>
References: <3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3301#issuecomment-52424953
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the game[1]  is distributed via zippyshare.com which (like many other file hostings) doesn't like automatic downloads. Probably, they need humans to view their ads. AFAIK simple tools like curl or wget can't download anything from there, but plowshare can, so I've used it and tried to mimic fetch*.nix design when wrote expression for src. Unfortunately, I didn't know about fixed-output  derivations at the moment. Could you point me to some concrete example? I'd like to do the things correctly.

The missing shebang is really a bug, I'll fix it.

[1] - http://www.ancardia.com/download.html
