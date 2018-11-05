From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Mon, 05 Nov 2018 19:48:58 +0000
Message-ID: <49768.c436011068@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436011068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=17a93a47-0b03-4791-934e-fe422eaaca2f)

Attempted: SDL, SDL2, atomicparsley, vim

The following builds were skipped because they don't evaluate on x86_64-linux: pinentry_mac

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev/lib  /nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev
/nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p3q7il15fakcgmmql0df0ywrg1lrqknr-SDL2-2.0.8-dev...
/nix/store/w6ayvanz3bjnydyqsnmdpgckq5a5hqz4-SDL-1.2.15
/nix/store/w5g8gcivvvi9binhmy6i34gi5b9g48yn-SDL2-2.0.8
/nix/store/n2j1k002bvvj1vkzm1aapjxad61aaspr-atomicparsley-0.9.6
/nix/store/2p3nfi1xhiy4l3j6mw01zpyy5qjjvw7i-vim-8.1.0490
```
