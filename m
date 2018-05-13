From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] graylog: 2.4.3 -> 2.4.4
Date: Sun, 13 May 2018 18:28:05 +0000
Message-ID: <40450.c388646353@nixpkgs.nixlore.dev>
In-Reply-To: <40450@nixpkgs.nixlore.dev>
References: <40450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40450#issuecomment-388646353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40450&attempt_id=27a6a4a3-bdbc-41f4-b5e3-17f23087c401)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-amd64-linux.so
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-s390x-linux.so
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-ppc64-linux.so
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-sparc64-solaris.so
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-x86-freebsd-6.so
shrinking /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/lib/sigar/libsigar-x86-linux.so
patching script interpreter paths in /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4
/nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4/bin/.graylogctl-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4...
/nix/store/ln3qffrxysxsp6yzk1i44hys1w8dnm8q-graylog-2.4.4
```
