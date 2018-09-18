From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 17:37:59 +0000
Message-ID: <46844.c422482694@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-422482694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=dc4a6902-c2cc-4814-899a-76cb3ffac305)

Attempted: gImageReader

Partial log (click to expand)
```
-- Installing: /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99/share/doc/gimagereader/manual.html
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99
shrinking /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99/bin/gimagereader-gtk
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99/bin
patching script interpreter paths in /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99
checking for references to /build in /nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99...
/nix/store/kjghn7j6i4hcdv0k976rw51ki9q9xbz3-gImageReader-3.2.99
```
