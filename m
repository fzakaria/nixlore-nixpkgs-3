From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch to fix CVE-2018-1000802
Date: Fri, 02 Nov 2018 01:29:09 +0000
Message-ID: <49623.c435241929@nixpkgs.nixlore.dev>
In-Reply-To: <49623@nixpkgs.nixlore.dev>
References: <49623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49623#issuecomment-435241929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49623&attempt_id=1b03cc01-31b0-4cb1-98e5-ae1568b25771)

Attempted: python27

Partial log (click to expand)
```
gzipping man pages under /nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/lib  /nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/bin
patching script interpreter paths in /nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15
/nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15...
wrong ELF type
/nix/store/0vpp642hgdd4nzyp3dn4syca5b77kn5i-python-2.7.15
```
