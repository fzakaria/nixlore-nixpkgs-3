From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 2.4.1 -> 2.4.3
Date: Thu, 08 Mar 2018 22:56:43 +0000
Message-ID: <36578.c371653668@nixpkgs.nixlore.dev>
In-Reply-To: <36578@nixpkgs.nixlore.dev>
References: <36578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36578#issuecomment-371653668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36578&attempt_id=3e7258fd-4bf2-4085-87d7-c4f6c14f3c79)

Partial log (click to expand)
```
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-amd64-linux.so
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-s390x-linux.so
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-ppc64-linux.so
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-x86-freebsd-6.so
shrinking /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/lib/sigar/libsigar-x86-linux.so
patching script interpreter paths in /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3
/nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3...
/nix/store/qyrv15995w1pl2vmf1i720ii4s9gb3x3-graylog-2.4.3
```
