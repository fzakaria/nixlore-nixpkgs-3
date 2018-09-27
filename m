From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Thu, 27 Sep 2018 04:15:11 +0000
Message-ID: <47408.c424953720@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-424953720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=d0c6c9bf-3feb-4258-8259-85f7e8a8fa96)

Attempted: abi-compliance-checker, abi-dumper, vtable-dumper

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3
/nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3...
/nix/store/h9v9hnr54ni3kd9qz3b8hbqj3ris7i1p-abi-compliance-checker-2.3
/nix/store/w1v91cmhadlp9zq3gp1g9z5jmgqj64p2-abi-dumper-1.1
/nix/store/9m2r1c4qh4p75gbrzgiyarnp8cpq1wlf-vtable-dumper-1.2
```
