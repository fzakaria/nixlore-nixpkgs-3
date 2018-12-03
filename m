From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 23:37:34 +0000
Message-ID: <51297.c443912446@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443912446
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik so adding `ncurses` to nativeBuildInputs of `mythes` should be enough.
Sorry it will make you rework your PR again and it was (almost) right the first time.
