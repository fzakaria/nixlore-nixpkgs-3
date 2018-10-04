From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 0.12.0 -> 0.12.1
Date: Thu, 04 Oct 2018 16:17:16 +0000
Message-ID: <47870.c427080163@nixpkgs.nixlore.dev>
In-Reply-To: <47870@nixpkgs.nixlore.dev>
References: <47870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47870#issuecomment-427080163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47870&attempt_id=87694b87-d20b-41e8-86af-d10e69d588fc)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1wa7nwkbf4nlisjnp7rjkh3k2829hp9-libinput-1.12.1/lib
patching script interpreter paths in /nix/store/n1wa7nwkbf4nlisjnp7rjkh3k2829hp9-libinput-1.12.1
checking for references to /build in /nix/store/n1wa7nwkbf4nlisjnp7rjkh3k2829hp9-libinput-1.12.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/148hx3hxxg20mbkvxdbhabxnlbsa8syj-libinput-1.12.1-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/148hx3hxxg20mbkvxdbhabxnlbsa8syj-libinput-1.12.1-dev/lib
patching script interpreter paths in /nix/store/148hx3hxxg20mbkvxdbhabxnlbsa8syj-libinput-1.12.1-dev
checking for references to /build in /nix/store/148hx3hxxg20mbkvxdbhabxnlbsa8syj-libinput-1.12.1-dev...
/nix/store/8qmircd06aylz2x842p6n5d3rv3ls61m-libinput-1.12.1-bin
```
