From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Sat, 16 May 2015 13:33:40 +0000
Message-ID: <7810.c102627881@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-102627881
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti The ncurses refactoring is due to @wkennington. I had to bring back `libncurses.so.5` so that older GHCs would at least build; I don't know why it is found at build time but not runtime.
