From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.1.10 -> 10.3.0
Date: Thu, 20 Sep 2018 21:36:04 +0000
Message-ID: <46921.c423341629@nixpkgs.nixlore.dev>
In-Reply-To: <46921@nixpkgs.nixlore.dev>
References: <46921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46921#issuecomment-423341629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46921&attempt_id=de3764fd-99b8-48f7-aaa6-7e73b25d5aa2)

Attempted: open-vm-tools

Partial log (click to expand)
```
/nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0/etc/vmware-tools/poweron-vm-default: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0/etc/vmware-tools/vm-support: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0...
moving /nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0/sbin/* to /nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/9s05k1l2542qghv0rdnmn6al6irfiw62-open-vm-tools-10.3.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s05k1l2542qghv0rdnmn6al6irfiw62-open-vm-tools-10.3.0-dev/lib
patching script interpreter paths in /nix/store/9s05k1l2542qghv0rdnmn6al6irfiw62-open-vm-tools-10.3.0-dev
checking for references to /build in /nix/store/9s05k1l2542qghv0rdnmn6al6irfiw62-open-vm-tools-10.3.0-dev...
/nix/store/s7ffffnpdpl3jgg5ks5q6l810wv9w3i7-open-vm-tools-10.3.0
```
