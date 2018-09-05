From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala: 0.34.17 -> 0.34.18, 0.36.13 -> 0.36.15, 0.38.9 -> 0.38.10, 0.40.6 -> 0.40.9
Date: Wed, 05 Sep 2018 10:12:02 +0000
Message-ID: <45743.c418676974@nixpkgs.nixlore.dev>
In-Reply-To: <45743@nixpkgs.nixlore.dev>
References: <45743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45743#issuecomment-418676974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45743&attempt_id=934e6e64-f0b3-4310-8571-e158cd52a7f8)

Attempted: vala_0_34, vala_0_36, vala_0_38

Partial log (click to expand)
```
gzipping man pages under /nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10/lib  /nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10/bin
patching script interpreter paths in /nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10
/nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/zdy1raridvdrpdbnghdzws4f1b9sgx51-vala-0.38.10-devdoc
/nix/store/ww293vc6l9dxym6qn66v2r6ld7019x6p-vala-0.34.18
/nix/store/7anv74brdksxvwhf0qanqp7qjwlh7wf0-vala-0.36.15
/nix/store/w13zxjwcz7i6mf9k5rhnqn35r7pjsn4k-vala-0.38.10
```
