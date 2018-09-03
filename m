From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Mark as broken on aarch64
Date: Mon, 03 Sep 2018 19:09:08 +0000
Message-ID: <46002.c418179073@nixpkgs.nixlore.dev>
In-Reply-To: <46002@nixpkgs.nixlore.dev>
References: <46002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46002#issuecomment-418179073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46002&attempt_id=53561129-1dfa-4654-a13d-a726b616d564)

Attempted: gitea

Partial log (click to expand)
```
checking for references to /build in /nix/store/0cj7l9rl1qssjck1djqf1w5cc4l3c3gv-gitea-1.5.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/q55bf9rlxylgc19jammawpk6gsh98vgb-gitea-1.5.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q55bf9rlxylgc19jammawpk6gsh98vgb-gitea-1.5.1
checking for references to /build in /nix/store/q55bf9rlxylgc19jammawpk6gsh98vgb-gitea-1.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/1gd6ga0j6wzx993cyw5fmbagy3n752gk-gitea-1.5.1-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1gd6ga0j6wzx993cyw5fmbagy3n752gk-gitea-1.5.1-data
checking for references to /build in /nix/store/1gd6ga0j6wzx993cyw5fmbagy3n752gk-gitea-1.5.1-data...
/nix/store/0cj7l9rl1qssjck1djqf1w5cc4l3c3gv-gitea-1.5.1-bin
```
