From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6 -> 5.6.1
Date: Mon, 10 Sep 2018 21:01:24 +0000
Message-ID: <46499.c420059615@nixpkgs.nixlore.dev>
In-Reply-To: <46499@nixpkgs.nixlore.dev>
References: <46499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46499#issuecomment-420059615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46499&attempt_id=34694860-9173-45c5-a588-87b1fb017323)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/lib/zsh/5.6.1/zsh/pcre.so
shrinking /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/lib/zsh/5.6.1/zsh/system.so
shrinking /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/lib/zsh/5.6.1/zsh/compctl.so
gzipping man pages under /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/lib  /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/bin
patching script interpreter paths in /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1
/nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1/share/zsh/5.6.1/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1...
/nix/store/i1jf0dbyc2qcbr79g9rn3glh0sjh13ms-zsh-5.6.1
```
