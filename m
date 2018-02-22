From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.8.3
Date: Thu, 22 Feb 2018 11:01:59 +0000
Message-ID: <35225.c367646515@nixpkgs.nixlore.dev>
In-Reply-To: <35225@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225#issuecomment-367646515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35225&attempt_id=66fb0a7a-5ac0-462a-a05c-6a08bb8f6c88)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3
shrinking /nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3/bin/pijul
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3/bin 
patching script interpreter paths in /nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3
checking for references to /tmp/nix-build-pijul-0.8.3.drv-0 in /nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3...
/nix/store/hrmw9js06rb247hfwsrb9y6dvl7mqwx9-pijul-0.8.3
```
