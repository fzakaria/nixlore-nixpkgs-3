From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Fri, 24 Aug 2018 09:10:12 +0000
Message-ID: <45560.c415701138@nixpkgs.nixlore.dev>
In-Reply-To: <45560@nixpkgs.nixlore.dev>
References: <45560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45560#issuecomment-415701138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45560&attempt_id=c4682c41-22f0-42ef-9ab6-878052809d5a)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[1]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bc6zai8ysf4384fq8j314rkncbl4vqfk-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/bc6zai8ysf4384fq8j314rkncbl4vqfk-libyaml-0.2.1
/nix/store/bc6zai8ysf4384fq8j314rkncbl4vqfk-libyaml-0.2.1
```
