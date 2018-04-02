From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Mon, 02 Apr 2018 11:13:39 +0000
Message-ID: <38147.c377909098@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377909098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=4f1f92c2-dd98-4165-a9d6-40eeae14175b)

Attempted: kmsxx, python27Packages.kmsxx, python36Packages.kmsxx

Partial log (click to expand)
```
shrinking /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10/lib  /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10
checking for references to /build in /nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10...
/nix/store/ck8rh6zhylv34bk3wcx99irjrq0dd0xy-kmsxx-2017-10-10
/nix/store/n2bf4zilzshilh4v81qjmvwa72jafdwx-kmsxx-2017-10-10
/nix/store/bccgflscx3qlrhfbj2iza4jg3fg0axkx-kmsxx-2017-10-10
```
