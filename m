From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaaa: 0.8.4 -> 0.9.2
Date: Fri, 07 Sep 2018 02:13:34 +0000
Message-ID: <46261.c419298362@nixpkgs.nixlore.dev>
In-Reply-To: <46261@nixpkgs.nixlore.dev>
References: <46261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46261#issuecomment-419298362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46261&attempt_id=a2f28ba8-3fdf-44ab-bd3b-738fbe57db07)

Attempted: jaaa

Partial log (click to expand)
```
install -d /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2/bin
install -m 755 jaaa /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2
shrinking /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2/bin/jaaa
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2/bin
patching script interpreter paths in /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2
checking for references to /build in /nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2...
/nix/store/y21jmnnmq309nc7xh4k8cav96wv7qnqj-jaaa-0.9.2
```
