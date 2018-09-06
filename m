From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.19 -> 4.20
Date: Thu, 06 Sep 2018 23:08:47 +0000
Message-ID: <46227.c419270185@nixpkgs.nixlore.dev>
In-Reply-To: <46227@nixpkgs.nixlore.dev>
References: <46227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46227#issuecomment-419270185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46227&attempt_id=f1a58dd9-52dc-4e09-be60-1c5f01c2059e)

Attempted: nspr

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bari7shmz5dwisfcp45m0cp10wm46kg3-nspr-4.20/lib
patching script interpreter paths in /nix/store/bari7shmz5dwisfcp45m0cp10wm46kg3-nspr-4.20
checking for references to /build in /nix/store/bari7shmz5dwisfcp45m0cp10wm46kg3-nspr-4.20...
shrinking RPATHs of ELF executables and libraries in /nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev/lib  /nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev/bin
patching script interpreter paths in /nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev
/nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/frq6wai1yv04xprqq7jzl3bnjydqjzbn-nspr-4.20-dev...
```
