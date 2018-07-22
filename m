From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.5 -> 2.4.6
Date: Sun, 22 Jul 2018 00:58:23 +0000
Message-ID: <43939.c406833367@nixpkgs.nixlore.dev>
In-Reply-To: <43939@nixpkgs.nixlore.dev>
References: <43939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43939#issuecomment-406833367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43939&attempt_id=835b8c04-3136-49e5-9bd3-33115f24ae7c)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-amd64-freebsd-6.so
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-ppc-linux.so
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-ia64-linux.so
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-x86-freebsd-5.so
shrinking /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/lib/sigar/libsigar-x86-solaris.so
patching script interpreter paths in /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6
/nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6...
/nix/store/nn41xgyh4jy2yl207zgsfyspylxflv5r-graylog-2.4.6
```
