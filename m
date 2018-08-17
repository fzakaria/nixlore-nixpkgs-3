From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.0 -> 6.5.1
Date: Fri, 17 Aug 2018 13:43:58 +0000
Message-ID: <45258.c413870400@nixpkgs.nixlore.dev>
In-Reply-To: <45258@nixpkgs.nixlore.dev>
References: <45258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45258#issuecomment-413870400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45258&attempt_id=7606bd91-2a0f-4ab1-8f1d-ecbf8561a25b)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/lib/libACE.so.6.5.1
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/lib  /nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/bin
patching script interpreter paths in /nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1
/nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl"
/nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl"
/nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1...
/nix/store/zbrx70ymip0x9miml2267na0liy380ih-ace-6.5.1
```
