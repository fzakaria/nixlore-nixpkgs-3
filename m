From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peru: 1.1.0 -> 1.1.3
Date: Wed, 28 Feb 2018 11:09:42 +0000
Message-ID: <35957.c369206734@nixpkgs.nixlore.dev>
In-Reply-To: <35957@nixpkgs.nixlore.dev>
References: <35957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35957#issuecomment-369206734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35957&attempt_id=3d6a1380-435c-4528-abc7-d494a71eeac8)

Partial log (click to expand)
```
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/empty/empty_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/git/git_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/hg/hg_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/noop_cache/noop_cache_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/print/print_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/rsync/rsync_plugin.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/lib/python3.6/site-packages/peru/resources/plugins/svn/svn_plugin.py: interpreter directive changed from " /usr/bin/env python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3...
wrapping `/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3/bin/peru'...
/nix/store/klw2fdk2n26l3dgmgzzrf3ik2nnxs4ip-peru-1.1.3
```
