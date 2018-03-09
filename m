From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Fri, 09 Mar 2018 16:57:22 +0000
Message-ID: <36661.c371872857@nixpkgs.nixlore.dev>
In-Reply-To: <36661@nixpkgs.nixlore.dev>
References: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661#issuecomment-371872857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36661&attempt_id=4976fb3e-c605-45b9-bf5a-e1979863f582)

Partial log (click to expand)
```
test -z "/nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b/share/man/man1" || /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p "/nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b/share/man/man1"
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 'man/pd.1' '/nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b/share/man/man1/pd.1'
make[2]: Leaving directory '/private/tmp/nix-build-phrasendrescher-1.2.2b.drv-0/phrasendrescher-1.2.2b'
make[1]: Leaving directory '/private/tmp/nix-build-phrasendrescher-1.2.2b.drv-0/phrasendrescher-1.2.2b'
post-installation fixup
gzipping man pages under /nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b/bin
patching script interpreter paths in /nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b
/nix/store/wg4nc3av6y7hj4l500y90n7z28dsgk3z-phrasendrescher-1.2.2b
```
