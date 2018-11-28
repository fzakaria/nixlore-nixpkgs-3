From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Wed, 28 Nov 2018 01:03:50 +0000
Message-ID: <49633.c442278608@nixpkgs.nixlore.dev>
In-Reply-To: <49633@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#issuecomment-442278608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49633&attempt_id=41ad3c2e-9fcd-4663-9779-248e1e6ab108)

Attempted: pulumi-bin

Partial log (click to expand)
```
shrinking /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin/pulumi-language-nodejs
shrinking /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin/pulumi-language-go
shrinking /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin/pulumi-language-python
shrinking /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin/pulumi
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin
patching script interpreter paths in /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2
/nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2/bin/pulumi-resource-pulumi-nodejs: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2...
/nix/store/05zjpida7yzvsfmy2lsllh4rzj2szvbk-pulumi-0.16.2
```
