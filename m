From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add chessx and stockfish (chess engine)
Date: Thu, 24 Dec 2015 15:40:03 +0000
Message-ID: <11931.c167127080@nixpkgs.nixlore.dev>
In-Reply-To: <11931@nixpkgs.nixlore.dev>
References: <11931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11931#issuecomment-167127080
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure `propagatedBuildInputs` is the right place to put what you're effectively making into a dependency. How does `chessx` detect the engine at runtime? Is it through the `PATH` or something else? I'd recommend locking that down a bit, if so.
