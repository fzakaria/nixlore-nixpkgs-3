From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.9.1 -> 27.9.2
Date: Sun, 20 May 2018 22:30:09 +0000
Message-ID: <40838.c390517838@nixpkgs.nixlore.dev>
In-Reply-To: <40838@nixpkgs.nixlore.dev>
References: <40838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40838#issuecomment-390517838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40838&attempt_id=0e569c4f-4bd1-43e0-ba75-5402ba566118)

Attempted: palemoon

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-27.9.2/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2/lib/palemoon-devel-27.9.2/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2...
/nix/store/5kg07d9qryxy21ikixc0273ngbm3zl3v-palemoon-27.9.2
```
