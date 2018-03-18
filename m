From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 5.2.1 -> 6.0.0
Date: Sun, 18 Mar 2018 21:18:15 +0000
Message-ID: <37345.c374048316@nixpkgs.nixlore.dev>
In-Reply-To: <37345@nixpkgs.nixlore.dev>
References: <37345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37345#issuecomment-374048316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37345&attempt_id=352896d5-86ac-48d5-83d8-ef67a91bd10f)

Attempted: varnish

Partial log (click to expand)
```
/nix/store/xzh59qhw49m6d5vizsj6iymyyk0514ac-varnish-6.0.0/share/varnish/vmodtool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python"
/nix/store/xzh59qhw49m6d5vizsj6iymyyk0514ac-varnish-6.0.0/share/varnish/vsctool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python"
moving /nix/store/xzh59qhw49m6d5vizsj6iymyyk0514ac-varnish-6.0.0/sbin/* to /nix/store/xzh59qhw49m6d5vizsj6iymyyk0514ac-varnish-6.0.0/bin
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iryryw6i6ch8hyfwxm2972zb4jfkb6fb-varnish-6.0.0-dev/lib
patching script interpreter paths in /nix/store/iryryw6i6ch8hyfwxm2972zb4jfkb6fb-varnish-6.0.0-dev
gzipping man pages under /nix/store/6yd4wa264kc22m7s230hc4qc21zr72pw-varnish-6.0.0-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6yd4wa264kc22m7s230hc4qc21zr72pw-varnish-6.0.0-man
/nix/store/xzh59qhw49m6d5vizsj6iymyyk0514ac-varnish-6.0.0
```
