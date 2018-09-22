From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.26.1 -> 3.26.2
Date: Sat, 22 Sep 2018 17:21:12 +0000
Message-ID: <47161.c423759645@nixpkgs.nixlore.dev>
In-Reply-To: <47161@nixpkgs.nixlore.dev>
References: <47161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47161#issuecomment-423759645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47161&attempt_id=7f6ab61d-f6b2-4a8e-854c-e80333c3f01f)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.26.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2/lib
patching script interpreter paths in /nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2
/nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2...
/nix/store/y9bap34bs9p5aidj8ifvzxrb4hfydmyq-Mopidy-Iris-3.26.2
```
