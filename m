From: "thefenriswolf" <thefenriswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim broken by recent (stdenv?) refactoring in master
Date: Sat, 23 Nov 2019 11:47:59 +0000
Message-ID: <73887.c557791259@nixpkgs.nixlore.dev>
In-Reply-To: <73887@nixpkgs.nixlore.dev>
References: <73887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73887#issuecomment-557791259
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue in stdenv-linux/setup
 `/nix/store/fiaj00zrmb7dynd2q9xmcrh5rn0mjwj0-stdenv-linux/setup: line 97: $'\r': command not found
builder for '/nix/store/frqmqjyg649bkqivqhzq041fxbfvsikw-cockpit-207.drv' failed with exit code 127`
