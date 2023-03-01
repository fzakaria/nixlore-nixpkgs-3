From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5: .qhelpgenerator-wrapped file not found
Date: Wed, 01 Mar 2023 12:08:02 +0000
Message-ID: <26347.c1450033875@nixpkgs.nixlore.dev>
In-Reply-To: <26347@nixpkgs.nixlore.dev>
References: <26347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26347#issuecomment-1450033875
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a issue anymore 
```
nix-repl> :bl qt5.env "blah" [ qt5.qttools ]
$ readlink -f ./repl-result-out/bin/qhelpgenerator
/nix/store/l907a612vwy2kxsg52kjzip2vcsd4ipz-qttools-5.15.8-dev/bin/qhelpgenerator
```
