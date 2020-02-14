From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.robotframework-debuglibrary: init at 1.2
Date: Fri, 14 Feb 2020 19:53:16 +0000
Message-ID: <80134.c586448366@nixpkgs.nixlore.dev>
In-Reply-To: <80134@nixpkgs.nixlore.dev>
References: <80134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80134#issuecomment-586448366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you just need the executable, we can move this out of `python-modules` and you can do the version pinning, but as it stands, this isn't ready to go into nixpkgs:
```
[2 built (2 failed), 3 copied (10.4 MiB), 1.8 MiB DL]
error: build of '/nix/store/gznsyv8vpwfavrkzscfi98qk1cmab314-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80134
2 package failed to build:
python37Packages.robotframework-debuglibrary python38Packages.robotframework-debuglibrary

1 package built:
python27Packages.robotframework-debuglibrary
```
