From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: 1.0.4 -> 1.0.5
Date: Tue, 27 Nov 2018 21:33:43 +0000
Message-ID: <51070.c442225339@nixpkgs.nixlore.dev>
In-Reply-To: <51070@nixpkgs.nixlore.dev>
References: <51070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51070#issuecomment-442225339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51070&attempt_id=ff74b872-1760-4327-b4be-d20eb875e3e5)

Attempted: kube-prompt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin
shrinking /nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin/bin/kube-prompt
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin/bin
patching script interpreter paths in /nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin
checking for references to /build in /nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/rfzmvr35wj90wc5zdh837nqlqmk4gpxg-kube-prompt-1.0.5-bin
```
