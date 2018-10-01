From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Mon, 01 Oct 2018 23:26:50 +0000
Message-ID: <45285.c426096835@nixpkgs.nixlore.dev>
In-Reply-To: <45285@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#issuecomment-426096835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45285&attempt_id=347ca179-f520-4868-9efa-25e561ca616e)

Attempted: makeself

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0
gzipping man pages under /nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0
/nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0...
/nix/store/0rdb5j2wpjn5vsjjs4rq3hmr6zpxqq2s-makeself-2.4.0
```
