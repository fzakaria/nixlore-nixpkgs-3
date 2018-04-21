From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Sat, 21 Apr 2018 20:25:32 +0000
Message-ID: <39109.c383327238@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109#issuecomment-383327238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39109&attempt_id=e779a9b4-64c4-46ad-b5cd-804b4e98d1af)

Attempted: root, haskellPackages.xxhash-ffi

Partial log (click to expand)
```
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootdrawtree: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rooteventselector: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootls: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootmkdir: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootmv: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootprint: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootrm: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/rootslimtree: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06/bin/prepareHistFactory: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8cy515vlxlpxhdvz11fjn78ys945zi4r-root-6.12.06...
```
