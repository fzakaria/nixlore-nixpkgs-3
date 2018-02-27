From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblo: 0.26 -> 0.29
Date: Tue, 27 Feb 2018 05:41:32 +0000
Message-ID: <35780.c368754210@nixpkgs.nixlore.dev>
In-Reply-To: <35780@nixpkgs.nixlore.dev>
References: <35780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35780#issuecomment-368754210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35780&attempt_id=e101eb1b-dd5e-451d-8a2a-1a34b4ece55b)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 liblo.pc '/nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-liblo-0.29.drv-0/liblo-0.29'
make[1]: Leaving directory '/private/tmp/nix-build-liblo-0.29.drv-0/liblo-0.29'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29/lib  /nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29/bin
patching script interpreter paths in /nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29
/nix/store/1zssdn4wgz9jwfqsaksyp1v795khhdml-liblo-0.29
```
