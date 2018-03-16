From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-wrapper: 0.4.0 -> 0.4.1
Date: Fri, 16 Mar 2018 14:07:41 +0000
Message-ID: <37174.c373723958@nixpkgs.nixlore.dev>
In-Reply-To: <37174@nixpkgs.nixlore.dev>
References: <37174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37174#issuecomment-373723958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37174&attempt_id=c83e4212-de43-484a-8826-d61aef4aa03a)

Attempted: dnscrypt-wrapper

Partial log (click to expand)
```
install -p dnscrypt-wrapper '/nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1/sbin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1
shrinking /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1/sbin/dnscrypt-wrapper
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1/sbin
patching script interpreter paths in /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1
checking for references to /build in /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1...
moving /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1/sbin/* to /nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1/bin
/nix/store/jfznykpk0d0c9b3skff1ld930f0lj8w8-dnscrypt-wrapper-0.4.1
```
