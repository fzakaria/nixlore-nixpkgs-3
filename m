From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.365 -> 0.10.420
Date: Fri, 09 Nov 2018 22:27:46 +0000
Message-ID: <50077.c437514763@nixpkgs.nixlore.dev>
In-Reply-To: <50077@nixpkgs.nixlore.dev>
References: <50077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50077#issuecomment-437514763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50077&attempt_id=844cce63-c35f-4e2b-b4a1-82d94b5cc25a)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qwpw2ylbq8kk0wsh7j4khsldkbm48jw-jackett-0.10.420/bin
patching script interpreter paths in /nix/store/5qwpw2ylbq8kk0wsh7j4khsldkbm48jw-jackett-0.10.420
/nix/store/5qwpw2ylbq8kk0wsh7j4khsldkbm48jw-jackett-0.10.420/share/jackett-0.10.420/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/5qwpw2ylbq8kk0wsh7j4khsldkbm48jw-jackett-0.10.420
```
