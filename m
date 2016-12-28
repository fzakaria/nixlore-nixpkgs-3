From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: Create ABI-version'd libtinfo
Date: Wed, 28 Dec 2016 00:44:14 +0000
Message-ID: <21368.c269403964@nixpkgs.nixlore.dev>
In-Reply-To: <21368@nixpkgs.nixlore.dev>
References: <21368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21368#issuecomment-269403964
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c826ec60909a00b6093b708aa907f7f1dd018558 breaks Vim. Can you look into this? Possibly we need to separate `libtinfo` (a compat derivation with just symlinks) and `ncurses` after all, but I'm not sure.
