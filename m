From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valum: 0.3.14 -> 0.3.15
Date: Sat, 10 Mar 2018 00:01:03 +0000
Message-ID: <36710.c371979750@nixpkgs.nixlore.dev>
In-Reply-To: <36710@nixpkgs.nixlore.dev>
References: <36710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36710#issuecomment-371979750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36710&attempt_id=75701f17-9016-48f6-bd35-3f514ab319a3)

Partial log (click to expand)
```
shrinking /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-fastcgi.so
shrinking /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-mock.so
shrinking /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-cgi.so
shrinking /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib/libvsgi-0.3.so
shrinking /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib/libvalum-0.3.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15/lib 
patching script interpreter paths in /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15
checking for references to /tmp/nix-build-valum-0.3.15.drv-0 in /nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15...
/nix/store/7w47g1l0qg7bzc1rrmllxxinjyg7zg5c-valum-0.3.15
```
