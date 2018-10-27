From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: fix darwin build
Date: Sat, 27 Oct 2018 16:54:37 +0000
Message-ID: <49284.c433636939@nixpkgs.nixlore.dev>
In-Reply-To: <49284@nixpkgs.nixlore.dev>
References: <49284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49284#issuecomment-433636939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49284&attempt_id=f8fad9a5-b110-4550-a258-cb5453b025a4)

Attempted: watchexec

Partial log (click to expand)
```
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckvmilhbjjf91s98n249vqspnnffyxxh-watchexec-1.9.0/bin
patching script interpreter paths in /nix/store/ckvmilhbjjf91s98n249vqspnnffyxxh-watchexec-1.9.0
/nix/store/ckvmilhbjjf91s98n249vqspnnffyxxh-watchexec-1.9.0
```
