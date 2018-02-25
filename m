From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 0.10.10 -> 0.10.11
Date: Sun, 25 Feb 2018 21:24:26 +0000
Message-ID: <35578.c368346004@nixpkgs.nixlore.dev>
In-Reply-To: <35578@nixpkgs.nixlore.dev>
References: <35578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35578#issuecomment-368346004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35578&attempt_id=1bc6d321-f005-4b92-9adb-8a980a344d47)

Partial log (click to expand)
```
/private/tmp/nix-build-caddy-0.10.11.drv-0/go /private/tmp/nix-build-caddy-0.10.11.drv-0
/private/tmp/nix-build-caddy-0.10.11.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap19wvbiib5lbqgkyymppaxyzwya80f2-caddy-0.10.11-bin/bin
patching script interpreter paths in /nix/store/ap19wvbiib5lbqgkyymppaxyzwya80f2-caddy-0.10.11-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ydmnlnaja26pwhqz768pc1ay38kfjk7a-caddy-0.10.11
/nix/store/ydmnlnaja26pwhqz768pc1ay38kfjk7a-caddy-0.10.11/share/go/src/github.com/mholt/caddy/dist/init/freebsd/caddy: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/ap19wvbiib5lbqgkyymppaxyzwya80f2-caddy-0.10.11-bin
```
