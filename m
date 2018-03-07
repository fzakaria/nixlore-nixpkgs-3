From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cl-launch: change platforms to unix
Date: Wed, 07 Mar 2018 08:11:53 +0000
Message-ID: <36403.c371057784@nixpkgs.nixlore.dev>
In-Reply-To: <36403@nixpkgs.nixlore.dev>
References: <36403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36403#issuecomment-371057784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36403&attempt_id=fd294ae5-e954-4708-8d7a-be0cfda0081d)

Partial log (click to expand)
```
Linking .asd file for cl-launch into '/nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1'/share/common-lisp/systems/
cc -Os -s -W -Wall -Werror -DCL_LAUNCH_SCRIPT="\"'/nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1'/bin/cl-launch\"" -o cl-shim cl-shim.c
ld: warning: option -s is obsolete and being ignored
cp -p cl-shim '/nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1'/bin/cl
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1/bin
patching script interpreter paths in /nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1
/nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1/bin/cl-launch: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/h0dna1bjqgzc6i6v9xf3kqfqfhdrpjil-cl-launch-4.1.4.1
```
