From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Fri, 23 Feb 2024 23:07:30 +0000
Message-ID: <81815.c1962116837@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-1962116837
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ScottFreeCode  Qt isn't too bad, see [the relevant section in the manual](hhttps://nixos.org/manual/nixpkgs/unstable/index.html#sec-language-qt). `qmake` or `cmake` is used automatically if you put it in `nativeBuildInputs`.
