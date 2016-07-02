From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 02 Jul 2016 19:15:36 +0000
Message-ID: <15995.c230117506@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230117506
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand that `stack --nix build` failure might be a `stack` related issue, I am currently in a situation where the simpler `stack build terminfo` (or `stack build --no-nix terminfo`) is failing with the same message ...

Is there a workaround ?
