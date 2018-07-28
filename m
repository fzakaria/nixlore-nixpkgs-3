From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sabyenc: init at 2.3.3
Date: Sat, 28 Jul 2018 03:51:42 +0000
Message-ID: <44152.c408580286@nixpkgs.nixlore.dev>
In-Reply-To: <44152@nixpkgs.nixlore.dev>
References: <44152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44152#issuecomment-408580286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44152&attempt_id=43c3c6fc-424d-4247-9aab-7cc5b688182e)

Attempted: python2.pkgs.sabyenc, python3.pkgs.sabyenc

The following builds were skipped because they don't evaluate on x86_64-linux: sabnzbd

Partial log (click to expand)
```
/build/sabyenc-3.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5
shrinking /nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5/lib/python3.6/site-packages/sabyenc.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5/lib
patching script interpreter paths in /nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5
checking for references to /build in /nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5...
/nix/store/9177wilyw583pg9hg4zkp1nw1qh7k8mx-python2.7-sabyenc-3.3.5
/nix/store/jxxrl37acz0b802gqsfhv2z78gal55ba-python3.6-sabyenc-3.3.5
```
