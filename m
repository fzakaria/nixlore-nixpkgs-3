From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.20.7 -> 1.21.0
Date: Sun, 19 Aug 2018 21:33:59 +0000
Message-ID: <45331.c414157532@nixpkgs.nixlore.dev>
In-Reply-To: <45331@nixpkgs.nixlore.dev>
References: <45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45331#issuecomment-414157532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45331&attempt_id=3685e320-3e2b-450d-ae69-f9d21522c83e)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib/enlightenment/modules/syscon/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib/enlightenment/modules/conf/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib/enlightenment/modules/xkbswitch/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib/enlightenment/modules/vkbd/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib/enlightenment/modules/conf_performance/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/lib  /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/bin
patching script interpreter paths in /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3
/nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/65sznq9n2sv0bhparyp7jrdqwzr52hi3-enlightenment-0.22.3...
```
