From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.1 -> 3.17.5
Date: Mon, 30 Apr 2018 21:32:03 +0000
Message-ID: <39755.c385535248@nixpkgs.nixlore.dev>
In-Reply-To: <39755@nixpkgs.nixlore.dev>
References: <39755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39755#issuecomment-385535248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39755&attempt_id=7dedd731-dac3-499f-9bdf-253164935e38)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5/lib
patching script interpreter paths in /nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5...
/nix/store/01r8pmjvgqv35zbjf1y6a8dzxy414947-Mopidy-Iris-3.17.5
```
