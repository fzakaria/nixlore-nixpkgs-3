From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 20.1 -> 20.2
Date: Wed, 02 May 2018 14:43:58 +0000
Message-ID: <39858.c386002477@nixpkgs.nixlore.dev>
In-Reply-To: <39858@nixpkgs.nixlore.dev>
References: <39858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39858#issuecomment-386002477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39858&attempt_id=3f972937-f45a-481c-a4a1-18a41f8adaf7)

Attempted: cjdns

Partial log (click to expand)
```
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/build/gyp/tools/pretty_gyp.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/build/gyp/tools/pretty_sln.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/build/gyp/tools/pretty_vcproj.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/build/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/checksparse.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/dependencies/libuv/gyp_uv.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/node.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2/share/cjdns/node_build/run_jshint: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2...
/nix/store/904mcd078ris7v1lygz2dh45jda47ahm-cjdns-20.2
```
