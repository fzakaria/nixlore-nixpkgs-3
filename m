From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Tue, 08 May 2018 20:03:43 +0000
Message-ID: <40133.c387525264@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387525264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40133&attempt_id=a91f7501-34ff-448e-ad06-b5793e972c29)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-amd64-freebsd-6.so
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-ppc-linux.so
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-ia64-linux.so
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-x86-freebsd-5.so
shrinking /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/lib/sigar/libsigar-x86-solaris.so
patching script interpreter paths in /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4
/nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4...
/nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4
```
