From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-otp: 1.0.0 -> 1.1.0
Date: Sun, 04 Mar 2018 20:46:34 +0000
Message-ID: <36308.c370262515@nixpkgs.nixlore.dev>
In-Reply-To: <36308@nixpkgs.nixlore.dev>
References: <36308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36308#issuecomment-370262515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36308&attempt_id=4375ba10-ecd0-42c6-88a1-80143fd0af60)

Partial log (click to expand)
```

pass-otp is installed succesfully

post-installation fixup
gzipping man pages under /nix/store/1c871m8j4fssib0z02ykr58qwclnsa6n-pass-otp-1.1.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1c871m8j4fssib0z02ykr58qwclnsa6n-pass-otp-1.1.0/lib
patching script interpreter paths in /nix/store/1c871m8j4fssib0z02ykr58qwclnsa6n-pass-otp-1.1.0
/nix/store/1c871m8j4fssib0z02ykr58qwclnsa6n-pass-otp-1.1.0/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/1c871m8j4fssib0z02ykr58qwclnsa6n-pass-otp-1.1.0
```
