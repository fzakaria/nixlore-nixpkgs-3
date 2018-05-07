From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Mon, 07 May 2018 19:15:28 +0000
Message-ID: <40133.c387172544@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387172544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40133&attempt_id=7cf7f000-f7b9-410a-8bc8-c4b5bae8a36e)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-amd64-linux.so
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-s390x-linux.so
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-ppc64-linux.so
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-x86-freebsd-6.so
shrinking /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/lib/sigar/libsigar-x86-linux.so
patching script interpreter paths in /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4
/nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4...
/nix/store/gmn56cahv180z6zakmlf63ga4d7qb8hs-graylog-2.4.4
```
