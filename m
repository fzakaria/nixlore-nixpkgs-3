From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Thu, 07 Mar 2019 16:01:08 +0000
Message-ID: <56860.c470584105@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-470584105
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be put in ```configureFlags``` during a normal build, but it looks like they are missing with shellFor?? I am not very familiar with how shellFor works though, so it may be in some other variable.

/cc @peti @Infinisil @ElvishJerricco
