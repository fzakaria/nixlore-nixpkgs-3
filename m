From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 20:34:37 +0000
Message-ID: <47493.c425558143@nixpkgs.nixlore.dev>
In-Reply-To: <47493@nixpkgs.nixlore.dev>
References: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493#issuecomment-425558143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47493&attempt_id=77ec0395-d086-4559-8232-8bc8e4e6acb6)

Attempted: libgaminggear, roccat-tools

Partial log (click to expand)
```
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatsuora.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatwidget.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatryostkl.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatsova.so.5.7.0
shrinking /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib/libroccatkoneplus.so.5.7.0
gzipping man pages under /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/lib  /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0/bin
patching script interpreter paths in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0
checking for references to /build in /nix/store/w27l38n3q5qslspny0wz5il1j07p0pb2-roccat-tools-5.7.0...
```
