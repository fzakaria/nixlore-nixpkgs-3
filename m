From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.4 -> 2.10.5
Date: Fri, 07 Sep 2018 00:11:22 +0000
Message-ID: <46238.c419280315@nixpkgs.nixlore.dev>
In-Reply-To: <46238@nixpkgs.nixlore.dev>
References: <46238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46238#issuecomment-419280315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46238&attempt_id=561a21be-0593-4164-a9c4-b690ea535312)

Attempted: lttng-tools

Partial log (click to expand)
```
shrinking /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/lib/lttng/libexec/lttng-consumerd
shrinking /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/bin/lttng-crash
shrinking /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/bin/lttng-sessiond
shrinking /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/bin/lttng
shrinking /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/bin/lttng-relayd
gzipping man pages under /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/lib  /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5/bin
patching script interpreter paths in /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5
checking for references to /build in /nix/store/ahrk1zy9nvra322irkvp8bpmaf5fzcn4-lttng-tools-2.10.5...
```
