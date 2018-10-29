From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.Pyro4: new package (at version 4.74)
Date: Mon, 29 Oct 2018 10:42:04 +0000
Message-ID: <49351.c433864133@nixpkgs.nixlore.dev>
In-Reply-To: <49351@nixpkgs.nixlore.dev>
References: <49351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49351#issuecomment-433864133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49351&attempt_id=5e9ed24b-8e04-4acc-8fa2-07edf97222b4)

Attempted: python27Packages.Pyro4, python27Packages.selectors34

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.serpe

Partial log (click to expand)
```
warning: no previously-included files matching '__pycache__' found anywhere in distribution
writing manifest file 'src/Pyro4.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/pl41q6pf182ll59mrrh37f1bkxajc5j1-python2.7-Pyro4-4.74
/nix/store/1mv39fb5il2niy3cmy30m1hbq7zjd8i7-python2.7-selectors34-1.2
```
