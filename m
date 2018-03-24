From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sat, 24 Mar 2018 03:37:05 +0000
Message-ID: <37722.c375843669@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-375843669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37722&attempt_id=0fd1fd84-cc06-46b1-9785-e169ae5e9745)

Attempted: openjdk9

Partial log (click to expand)
```
shrinking /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib/openjdk/jre/lib/libmanagement_agent.so
shrinking /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib/openjdk/jre/lib/libdt_socket.so
shrinking /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib/openjdk/jre/lib/jli/libjli.so
shrinking /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib/openjdk/jre/lib/libsctp.so
shrinking /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib/openjdk/jre/lib/liblcms.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/lib  /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre/bin
patching script interpreter paths in /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre
checking for references to /build in /nix/store/jcnwpykq9529kyam43a2p88zmysrkkxn-openjdk-9.0.4-b12-jre...
/nix/store/55vbjsraj032ljyqzxyqspq997k5hcjp-openjdk-9.0.4-b12
```
