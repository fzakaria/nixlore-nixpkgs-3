From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.1 -> 3.2
Date: Fri, 31 Aug 2018 01:50:24 +0000
Message-ID: <45835.c417524114@nixpkgs.nixlore.dev>
In-Reply-To: <45835@nixpkgs.nixlore.dev>
References: <45835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45835#issuecomment-417524114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45835&attempt_id=1a26087f-9bdc-42ac-a7f5-e6d27018cd7a)

Attempted: git-cola

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/lib  /nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/bin
patching script interpreter paths in /nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2
/nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/share/git-cola/bin/ssh-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/share/git-cola/bin/git-xbase: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/share/git-cola/bin/ssh-askpass-darwin: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2...
wrapping `/nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/bin/git-cola'...
wrapping `/nix/store/r9fkdbzw8v8gnqic28fp3pxgwxflqgf8-git-cola-3.2/bin/git-dag'...
postPatchMkspecs
```
