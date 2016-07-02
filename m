From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 02 Jul 2016 23:51:42 +0000
Message-ID: <15995.c230127695@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230127695
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't use Stack without the --nix flag due to commercialhaskell/stack#826. I have to use the --nix flag.

Actually, you need a working compiler in $PATH and the `--nix` flag just happens to provide one. If you use Nix to install a working compiler instead, however, then stack will work just fine without `--nix`.
