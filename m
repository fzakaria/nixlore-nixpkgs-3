From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: CVE-2018-16843, CVE-2018-16844 updates
Date: Thu, 15 Nov 2018 18:08:50 +0000
Message-ID: <50417.c439136484@nixpkgs.nixlore.dev>
In-Reply-To: <50417@nixpkgs.nixlore.dev>
References: <50417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50417#issuecomment-439136484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50417&attempt_id=f3825a70-a3f9-4f27-82f6-52679d3c50a6)

Attempted: nginxMainline, nginxStable

Partial log (click to expand)
```
test -d '/nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6/logs' \
        || mkdir -p '/nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6/logs'
make[1]: Leaving directory '/build/nginx-1.15.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6
shrinking /nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6/bin/nginx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6/bin
patching script interpreter paths in /nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6
checking for references to /build in /nix/store/jzqdif48f7sm79x6ic8b5pd3dirfhi4z-nginx-1.15.6...
```
