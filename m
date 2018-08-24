From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Fri, 24 Aug 2018 09:08:01 +0000
Message-ID: <45560.c415700594@nixpkgs.nixlore.dev>
In-Reply-To: <45560@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#issuecomment-415700594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45560&attempt_id=e4e70755-adb2-4a2e-a412-42dc17c13da3)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/build/yaml-0.2.1/tests'
make[1]: Leaving directory '/build/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1
shrinking /nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1
checking for references to /build in /nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1...
/nix/store/smm4kjfq2cpg8f6bbcxmirk8l2gqygzz-libyaml-0.2.1
```
