From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 17:23:28 +0000
Message-ID: <45778.c417399823@nixpkgs.nixlore.dev>
In-Reply-To: <45778@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#issuecomment-417399823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45778&attempt_id=7d424e31-eb3d-47ef-a01d-7f1d4b2954c0)

Attempted: kythe

Partial log (click to expand)
```
shrinking /nix/store/wcrxqz1879ds2axp2iajk5lbz4khr87y-kythe-0.0.28/indexers/go_indexer
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wcrxqz1879ds2axp2iajk5lbz4khr87y-kythe-0.0.28
/nix/store/wcrxqz1879ds2axp2iajk5lbz4khr87y-kythe-0.0.28/extractors/javac-wrapper.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wcrxqz1879ds2axp2iajk5lbz4khr87y-kythe-0.0.28...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/wcrxqz1879ds2axp2iajk5lbz4khr87y-kythe-0.0.28
```
