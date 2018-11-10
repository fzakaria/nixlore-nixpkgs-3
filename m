From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.click-repl: init at 0.1.6
Date: Sat, 10 Nov 2018 14:02:00 +0000
Message-ID: <49827.c437585966@nixpkgs.nixlore.dev>
In-Reply-To: <49827@nixpkgs.nixlore.dev>
References: <49827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49827#issuecomment-437585966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49827&attempt_id=9233a3d0-957f-4b82-a3b7-c8a9ba8d5e4c)

Attempted: python2Packages.click-repl, python3Packages.click-repl

Partial log (click to expand)
```
warning: no previously-included files matching '*.pyd' found anywhere in distribution
writing manifest file 'click_repl.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/g5hgj5z52njgbcrsbz1m9qm5m6r4q267-python2.7-click-repl-0.1.6
/nix/store/75k37yxnk5h7ijdrsccdwrw8qfxji5a6-python3.6-click-repl-0.1.6
```
