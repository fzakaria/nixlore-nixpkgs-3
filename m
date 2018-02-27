From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburcu: 0.9.5 -> 0.10.1
Date: Tue, 27 Feb 2018 06:10:12 +0000
Message-ID: <35810.c368758713@nixpkgs.nixlore.dev>
In-Reply-To: <35810@nixpkgs.nixlore.dev>
References: <35810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35810#issuecomment-368758713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35810&attempt_id=0588192a-a1cc-4680-a0f1-ed8d1e8f13d1)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-liburcu-0.10.1.drv-0/userspace-rcu-0.10.1'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/iqpwgp5ydq7sxfphr8jhv3a360r8vpa6-liburcu-0.10.1/share/doc/userspace-rcu'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 LICENSE README.md '/nix/store/iqpwgp5ydq7sxfphr8jhv3a360r8vpa6-liburcu-0.10.1/share/doc/userspace-rcu'
make[2]: Leaving directory '/private/tmp/nix-build-liburcu-0.10.1.drv-0/userspace-rcu-0.10.1'
make[1]: Leaving directory '/private/tmp/nix-build-liburcu-0.10.1.drv-0/userspace-rcu-0.10.1'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqpwgp5ydq7sxfphr8jhv3a360r8vpa6-liburcu-0.10.1/lib
patching script interpreter paths in /nix/store/iqpwgp5ydq7sxfphr8jhv3a360r8vpa6-liburcu-0.10.1
```
