From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 13 Feb 2018 22:12:21 +0000
Message-ID: <33708.c365422854@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365422854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=484c56a4-1bd4-4522-903e-4265ba8bcc04)

Partial log (click to expand)
```
test -d '/nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2/logs' \
	|| mkdir -p '/nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2/logs'
make[1]: Leaving directory '/tmp/nix-build-nginx-1.12.2.drv-0/nginx-1.12.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2
shrinking /nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2/bin/nginx
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2/bin 
patching script interpreter paths in /nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2
checking for references to /tmp/nix-build-nginx-1.12.2.drv-0 in /nix/store/8s9laic3cc3nivq9izqll31q8p2f6raz-nginx-1.12.2...
```
