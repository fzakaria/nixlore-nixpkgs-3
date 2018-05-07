From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Mon, 07 May 2018 19:15:04 +0000
Message-ID: <40133.c387172427@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387172427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40133&attempt_id=8d5aaece-b628-4188-8e81-688ea1349bb0)

Attempted: graylog

Partial log (click to expand)
```
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-amd64-solaris.so
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-x86-freebsd-5.so
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-x86-solaris.so
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-ia64-hpux-11.sl
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-ia64-linux.so
shrinking /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/lib/sigar/libsigar-sparc-solaris.so
patching script interpreter paths in /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4
/nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4/bin/graylogctl: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4...
/nix/store/yd05llvfamccp6aqw06h6h0il8fbamrd-graylog-2.4.4
```
