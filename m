From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.16.6 -> 6.0.2
Date: Wed, 08 Aug 2018 21:41:12 +0000
Message-ID: <44768.c411561632@nixpkgs.nixlore.dev>
In-Reply-To: <44768@nixpkgs.nixlore.dev>
References: <44768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44768#issuecomment-411561632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44768&attempt_id=f58f7672-4503-45ab-b364-7b963246aad8)

Attempted: insomnia

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2
shrinking /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2/lib/libnode.so
shrinking /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2/lib/libffmpeg.so
shrinking /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2/share/insomnia/insomnia
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2/lib  /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2/bin
patching script interpreter paths in /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2...
/nix/store/cbc8k7zlxjypx6sfk5wkn7xb9nx0s4rl-insomnia-6.0.2
```
