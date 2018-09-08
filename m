From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git, gpgme: use default texinfo
Date: Sat, 08 Sep 2018 23:36:34 +0000
Message-ID: <46404.c419680008@nixpkgs.nixlore.dev>
In-Reply-To: <46404@nixpkgs.nixlore.dev>
References: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404#issuecomment-419680008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46404&attempt_id=18e18824-281e-490d-87ac-8b012bf41251)

Attempted: git, gpgme

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/is25lc65534gcwr83w41ffmcb6c5a9qy-gpgme-1.11.1-dev/lib  /nix/store/is25lc65534gcwr83w41ffmcb6c5a9qy-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/is25lc65534gcwr83w41ffmcb6c5a9qy-gpgme-1.11.1-dev
/nix/store/is25lc65534gcwr83w41ffmcb6c5a9qy-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/is25lc65534gcwr83w41ffmcb6c5a9qy-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/klfqqz0vih81yjpg2x3lgy6rl754slja-gpgme-1.11.1-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/klfqqz0vih81yjpg2x3lgy6rl754slja-gpgme-1.11.1-info
checking for references to /build in /nix/store/klfqqz0vih81yjpg2x3lgy6rl754slja-gpgme-1.11.1-info...
/nix/store/6zcm8dspsr9kg400yzm1k6r6rxx8qq0x-git-2.18.0
/nix/store/ahrbfr42rbkbvza8bsbha9m8jskmkdgj-gpgme-1.11.1
```
