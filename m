From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: init at 3.9.73
Date: Wed, 13 Jun 2018 11:17:38 +0000
Message-ID: <41891.c396902440@nixpkgs.nixlore.dev>
In-Reply-To: <41891@nixpkgs.nixlore.dev>
References: <41891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41891#issuecomment-396902440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41891&attempt_id=597ec9a6-8397-4654-8a2f-71ad661ca7d1)

Attempted: xcircuit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73
shrinking /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/lib/xcircuit-3.9/xcircuit.so
shrinking /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/lib/xcircuit-3.9/xcircexec
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/lib  /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/bin
patching script interpreter paths in /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73
/nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/lib/xcircuit-3.9/tkcon.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73/bin/xcircuit: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/b7d8z6r8agyb4dhlwklisb5ngg73hvig-xcircuit-3.9.73...
```
