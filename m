From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.Pyro4: new package (at version 4.74)
Date: Mon, 29 Oct 2018 10:42:09 +0000
Message-ID: <49351.c433864154@nixpkgs.nixlore.dev>
In-Reply-To: <49351@nixpkgs.nixlore.dev>
References: <49351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49351#issuecomment-433864154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49351&attempt_id=e49f296f-d876-404c-9aa0-a3461b869292)

Attempted: python27Packages.Pyro4, python27Packages.selectors34

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.serpe

Partial log (click to expand)
```
warning: no previously-included files matching '__pycache__' found anywhere in distribution
writing manifest file 'src/Pyro4.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/32pyyx6zrm5kmjk4l5qbbxkn1fvvscrs-python2.7-Pyro4-4.74
/nix/store/cfg08j1axwc9vl465ycdayvkagbxpsqx-python2.7-selectors34-1.2
```
