From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 20:15:22 +0000
Message-ID: <47493.c425553415@nixpkgs.nixlore.dev>
In-Reply-To: <47493@nixpkgs.nixlore.dev>
References: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493#issuecomment-425553415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47493&attempt_id=0b9f3888-86ab-42c3-bf89-b422addfafeb)

Attempted: libgaminggear, roccat-tools

Partial log (click to expand)
```
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccat.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatnyth.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatiskufx.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatiskuwidget.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatkonepuremilitarywidget.so.5.7.0
gzipping man pages under /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib  /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/bin
patching script interpreter paths in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0
checking for references to /build in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0...
```
