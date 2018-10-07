From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dpath: init at 1.4.2
Date: Sun, 07 Oct 2018 15:28:53 +0000
Message-ID: <47887.c427661911@nixpkgs.nixlore.dev>
In-Reply-To: <47887@nixpkgs.nixlore.dev>
References: <47887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47887#issuecomment-427661911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47887&attempt_id=37a973c7-efc6-4a05-9b42-415a9f959f55)

Attempted: python2Packages.dpath, python3Packages.dpath

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5glxv269v9klqs44ncs80vr5wdgjp649-python3.6-dpath-1.4.2
checking for references to /build in /nix/store/5glxv269v9klqs44ncs80vr5wdgjp649-python3.6-dpath-1.4.2...
running install tests
.................................................
----------------------------------------------------------------------
Ran 49 tests in 0.148s

OK
/nix/store/iqkjix2psipqyk451f9bczgs5lx3cby8-python2.7-dpath-1.4.2
/nix/store/5glxv269v9klqs44ncs80vr5wdgjp649-python3.6-dpath-1.4.2
```
