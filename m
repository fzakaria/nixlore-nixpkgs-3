From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyunbound: 1.6.0 -> 1.7.3
Date: Tue, 03 Jul 2018 22:21:52 +0000
Message-ID: <42952.c402308932@nixpkgs.nixlore.dev>
In-Reply-To: <42952@nixpkgs.nixlore.dev>
References: <42952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42952#issuecomment-402308932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42952&attempt_id=74046c15-3c7a-4f0b-8c0b-f9c84eb5dbe7)

Attempted: python27Packages.pyunbound

Partial log (click to expand)
```
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/unbound-control.8 /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/share/man/man8
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/unbound-control.8 /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/share/man/man8/unbound-control-setup.8
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/unbound-anchor.8 /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/share/man/man8
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/unbound.conf.5 /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/share/man/man5
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/unbound-host.1 /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/share/man/man1
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 755 unbound-control-setup /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/bin/unbound-control-setup
if test ! -e /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/etc/unbound/unbound.conf; then /nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -d `dirname /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/etc/unbound/unbound.conf`; /nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash ./install-sh -c -m 644 doc/example.conf /nix/store/4ipg2k77ybimwlbv5n2x135151np2k74-pyunbound-1.7.3/etc/unbound/unbound.conf; fi
/nix/store/7amnc2662p390bgzj6c0snylj19vxmj2-stdenv-darwin/setup: line 111: patchelf: command not found
builder for '/nix/store/gj9a4wz65djrwh07i0k8bvkhip148v50-pyunbound-1.7.3.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/gj9a4wz65djrwh07i0k8bvkhip148v50-pyunbound-1.7.3.drv' failed
```
