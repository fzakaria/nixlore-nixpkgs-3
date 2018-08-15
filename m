From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libxml2: fix CVE-2018-14567 & CVE-2018-14404 & CVE-2018-9251
Date: Wed, 15 Aug 2018 21:16:06 +0000
Message-ID: <45087.c413339769@nixpkgs.nixlore.dev>
In-Reply-To: <45087@nixpkgs.nixlore.dev>
References: <45087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45087#issuecomment-413339769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45087&attempt_id=5e69d6dc-dd5a-45ab-8ebd-fee317c1afe1)

Attempted: libxml2

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlpri2hv9lbpmb28qkl6im4yv3si5gvf-libxml2-2.9.7-py/lib
patching script interpreter paths in /nix/store/rlpri2hv9lbpmb28qkl6im4yv3si5gvf-libxml2-2.9.7-py
checking for references to /build in /nix/store/rlpri2hv9lbpmb28qkl6im4yv3si5gvf-libxml2-2.9.7-py...
Moving /nix/store/vywwsqjz3gpdrqc3hpilw8s043xzmmwc-libxml2-2.9.7-bin/bin/xml2-config to /nix/store/s9gimgx6aqkj4y4hah0b9ggvyc4iabhr-libxml2-2.9.7-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/vywwsqjz3gpdrqc3hpilw8s043xzmmwc-libxml2-2.9.7-bin/bin': Directory not empty
Moving /nix/store/mzpcmn5hggx412gq8zfbwrcbnx8p9rdy-libxml2-2.9.7/lib/xml2Conf.sh to /nix/store/s9gimgx6aqkj4y4hah0b9ggvyc4iabhr-libxml2-2.9.7-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/mzpcmn5hggx412gq8zfbwrcbnx8p9rdy-libxml2-2.9.7/lib': Directory not empty
Moving /nix/store/sq0d65ld1j8x23clcgg0hq3mbda597lk-libxml2-2.9.7-man/share/man/man1 to /nix/store/vywwsqjz3gpdrqc3hpilw8s043xzmmwc-libxml2-2.9.7-bin/share/man/man1
rmdir: failed to remove '/nix/store/sq0d65ld1j8x23clcgg0hq3mbda597lk-libxml2-2.9.7-man/share/man': Directory not empty
```
