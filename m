From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clingo: fix URL
Date: Mon, 12 Mar 2018 17:35:08 +0000
Message-ID: <36871.c372396645@nixpkgs.nixlore.dev>
In-Reply-To: <36871@nixpkgs.nixlore.dev>
References: <36871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36871#issuecomment-372396645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36871&attempt_id=1a52b519-0daf-4774-a0d2-8277e8c71425)

Attempted: clingo

Partial log (click to expand)
```
shrinking /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/bin/clingo
shrinking /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/bin/lpconvert
shrinking /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/bin/gringo
shrinking /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/bin/reify
shrinking /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/lib/libclingo.so.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/lib  /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2/bin 
patching script interpreter paths in /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2
checking for references to /tmp/nix-build-clingo-5.2.2.drv-0 in /nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2...
/nix/store/gylvga31c3b31c0hyn6vaqlfxlyy627x-clingo-5.2.2
```
