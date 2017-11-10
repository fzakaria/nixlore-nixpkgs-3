From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Fri, 10 Nov 2017 21:32:06 +0000
Message-ID: <31384.c343592824@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343592824
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| Game | Steam | Steam w/o `STEAM_RUNTIME` | Steam beta w/o `STEAM_RUNTIME` |
| -------- | ---------- | -------------------------- | ----------------------------------- |
| Din's Curse | [No multiplayer (tweet)](https://twitter.com/yegortimoshenko/status/928036462053994496) | [No multiplayer (tweet)](https://twitter.com/yegortimoshenko/status/928036462053994496) | [Doesn't start (log)](https://gist.githubusercontent.com/yegortimoshenko/207944be1dea5dcdaa45bf4b6f5ce150/raw/a7f9f806e30460ace016af6f8afbd03750542e05/20171110-steam-no-runtime-dinscurse.log) |
| Don't Starve Together | OK | No sound | No sound |
| Jazzpunk | OK | No sound | No sound |
| Quadrilateral Cowboy | OK | OK | OK |
| Planescape: Torment: Enhanced Edition | OK | OK | OK |
| The Talos Principle | OK | OK | OK |
| Undertale | OK | OK | OK |

I'll keep this table updated with further testing...
