From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.4 -> 2.4.5
Date: Fri, 08 Jun 2018 13:43:38 +0000
Message-ID: <41686.c395764798@nixpkgs.nixlore.dev>
In-Reply-To: <41686@nixpkgs.nixlore.dev>
References: <41686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41686#issuecomment-395764798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41686&attempt_id=0405c3c4-01ae-4174-9c77-cd67ddc2d23b)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-amd64-linux.so
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-s390x-linux.so
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-ppc64-linux.so
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-x86-freebsd-6.so
shrinking /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/lib/sigar/libsigar-x86-linux.so
patching script interpreter paths in /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5
/nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5...
/nix/store/pspgb66lmdrw95snfq8c73kv96p9k9g2-graylog-2.4.5
```
