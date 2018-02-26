From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.15.1 -> 1.16
Date: Mon, 26 Feb 2018 10:12:21 +0000
Message-ID: <35657.c368452060@nixpkgs.nixlore.dev>
In-Reply-To: <35657@nixpkgs.nixlore.dev>
References: <35657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35657#issuecomment-368452060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35657&attempt_id=1f001033-751f-4299-911f-c1775e97bf50)

Partial log (click to expand)
```
 chmod +x '/nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16/share/automake-1.16/tap-driver.sh'
make[2]: Leaving directory '/tmp/nix-build-automake-1.16.drv-0/automake-1.16'
make[1]: Leaving directory '/tmp/nix-build-automake-1.16.drv-0/automake-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16
gzipping man pages under /nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16/bin 
checking for references to /tmp/nix-build-automake-1.16.drv-0 in /nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16...
/nix/store/5m16linyvj60426b7hlzmz73yl6bhs4k-automake-1.16
```
