From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peru: 1.1.3 -> 1.1.4
Date: Sat, 21 Jul 2018 19:46:51 +0000
Message-ID: <43914.c406819523@nixpkgs.nixlore.dev>
In-Reply-To: <43914@nixpkgs.nixlore.dev>
References: <43914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43914#issuecomment-406819523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43914&attempt_id=9d43b468-4110-4c3c-9d9d-368fdcb21b39)

Attempted: peru

Partial log (click to expand)
```
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/empty/empty_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/git/git_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/hg/hg_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/noop_cache/noop_cache_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/print/print_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/rsync/rsync_plugin.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/lib/python3.6/site-packages/peru/resources/plugins/svn/svn_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4...
wrapping `/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4/bin/peru'...
/nix/store/sdcyjinvr547lxm0bsgzh15as7x6c6l2-peru-1.1.4
```
