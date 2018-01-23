From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Tue, 23 Jan 2018 10:08:16 +0000
Message-ID: <32969.c359741939@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-359741939
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wanggang1 nixpkgs always contains all changes from nixos, if I'm not mistaken. So you can use nixpkgs, that's no problem. (The advantage of nixos is that there is continuous integration, i.e. all packages are tested and built before something is pushed to the channel.)

What you need to do is update your channel, something like `nix-channel --update`, depending on your exact configuration. If you do that, and rerun the command you mentioned, it should not complain about `cabal-helper` anymore.
