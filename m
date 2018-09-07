From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.10.1 -> 2.10.2
Date: Fri, 07 Sep 2018 01:07:32 +0000
Message-ID: <46252.c419288523@nixpkgs.nixlore.dev>
In-Reply-To: <46252@nixpkgs.nixlore.dev>
References: <46252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46252#issuecomment-419288523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46252&attempt_id=be1abe86-eb39-4fa5-94bf-5c5255f56497)

Attempted: lttng-ust

Partial log (click to expand)
```
shrinking /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib/liblttng-ust-fd.so.0.0.0
shrinking /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib/liblttng-ust-tracepoint.so.0.0.0
shrinking /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib/liblttng-ust.so.0.0.0
shrinking /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib/liblttng-ust-fork.so.0.0.0
shrinking /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib/liblttng-ust-cyg-profile-fast.so.0.0.0
gzipping man pages under /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/lib  /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2/bin
patching script interpreter paths in /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2
checking for references to /build in /nix/store/kz9xmi1s9z9vsghq3cr651i6wr33vf63-lttng-ust-2.10.2...
```
