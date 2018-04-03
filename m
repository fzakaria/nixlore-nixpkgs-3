From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Tue, 03 Apr 2018 09:01:30 +0000
Message-ID: <38231.c378179903@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-378179903
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've try to follow the building [instruction](https://github.com/onivim/oni/wiki/Development#linux) but have no luck. `yarn install` give me error about missing `/bin/cat`.

~~~~
$ nix-shell -p yarn nodejs-8_x xorg.libxkbfile x11 python
[nix-shell]$ yarn install

./configure: ./sharpbang: /bin/cat: bad interpreter: No such file or directory
./configure: ./sharpbang2: /usr/bin/cat: bad interpreter: No such file or directory
~~~~

The problem seem solvable but I have little knowledge on `yarn` and `node` things.

Maybe `yarn2nix` might be the correct way to do this.
