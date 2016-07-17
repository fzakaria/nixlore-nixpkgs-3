From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: revived clang patch
Date: Sun, 17 Jul 2016 13:29:14 +0000
Message-ID: <10622.c233182043@nixpkgs.nixlore.dev>
In-Reply-To: <10622@nixpkgs.nixlore.dev>
References: <10622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10622#issuecomment-233182043
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I already commented on commit f56a319e3ef1518274026d3350dfdca956a7ac1e, I'm not sure if anyone's seen it. This patch is what keeps ncurses 6.0 from compiling on darwin (macOS 10.11.6). It's rather obvious if you look at http://hydra.nixos.org/build/37537876/nixlog/1/raw. Vanilla 6.0 compiles fine.
