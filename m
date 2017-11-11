From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Sat, 11 Nov 2017 16:55:49 +0000
Message-ID: <31511.r75936401@nixpkgs.nixlore.dev>
In-Reply-To: <31511@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#pullrequestreview-75936401
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've tested this both with Argentum Age (`citadel`) and Frogatto and it doesn't work. This should at least install `data/` and `modules/` as well as the engine binary, otherwise games can't run.

Currently, this only runs if I fetch `anura` from master, copy game files to `modules/game-name` in `anura` directory, build this derivation and start with `result/bin/anura --module=game-name`.
