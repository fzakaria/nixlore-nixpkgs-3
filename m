From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.1 -> 2.4.3
Date: Thu, 08 Mar 2018 22:56:42 +0000
Message-ID: <36578.c371653663@nixpkgs.nixlore.dev>
In-Reply-To: <36578@nixpkgs.nixlore.dev>
References: <36578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36578#issuecomment-371653663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36578&attempt_id=80a823d5-c3f1-4990-a9e7-b1fc9b300881)

Partial log (click to expand)
```
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-amd64-freebsd-6.so
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-amd64-solaris.so
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-x86-freebsd-5.so
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-x86-solaris.so
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-ia64-hpux-11.sl
shrinking /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/lib/sigar/libsigar-ia64-linux.so
patching script interpreter paths in /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3
/nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3...
/nix/store/y7qjg92cplcsi506l0jf3gjf9hgbljb0-graylog-2.4.3
```
