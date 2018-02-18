From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.6.2 -> 27.7.2
Date: Sun, 18 Feb 2018 02:52:52 +0000
Message-ID: <35090.c366488541@nixpkgs.nixlore.dev>
In-Reply-To: <35090@nixpkgs.nixlore.dev>
References: <35090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35090#issuecomment-366488541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35090&attempt_id=c043202b-2ff2-4ec0-9606-5256c23246e9)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-27.7.2/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/bin/python"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/bin/python"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/bin/python"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/bin/python"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2/lib/palemoon-devel-27.7.2/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2...
/nix/store/gnz512nra6gva4kkpcanr2s5rpl1z3dn-palemoon-27.7.2
```
