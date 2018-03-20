From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gst-python: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:38:32 +0000
Message-ID: <37435.c374566636@nixpkgs.nixlore.dev>
In-Reply-To: <37435@nixpkgs.nixlore.dev>
References: <37435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37435#issuecomment-374566636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37435&attempt_id=e75b9ef5-b027-4120-bfda-a09639da456f)

Attempted: python27Packages.gst-python

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gst-python-1.12.4.drv-0/gst-python-1.12.4'
make[1]: Leaving directory '/private/tmp/nix-build-gst-python-1.12.4.drv-0/gst-python-1.12.4'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/16j9zxvrd5wcyw5kcnnzdrq5jh5kc3qq-gst-python-1.12.4/lib
patching script interpreter paths in /nix/store/16j9zxvrd5wcyw5kcnnzdrq5jh5kc3qq-gst-python-1.12.4
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
/nix/store/16j9zxvrd5wcyw5kcnnzdrq5jh5kc3qq-gst-python-1.12.4
```
