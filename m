From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.13 -> 0.13.1
Date: Sat, 31 Mar 2018 14:04:26 +0000
Message-ID: <38222.c377695335@nixpkgs.nixlore.dev>
In-Reply-To: <38222@nixpkgs.nixlore.dev>
References: <38222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38222#issuecomment-377695335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38222&attempt_id=71cca39a-d4d7-49be-b4a3-95b7549a85c6)

Attempted: json_c

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-json-c-0.13.1.drv-0/json-c-0.13.1/tests'
post-installation fixup
Patching '/nix/store/i08dfy2wjvddbvwcywmhvfcqc7sxpa27-json-c-0.13.1-dev/lib/pkgconfig/json-c.pc' includedir to output /nix/store/i08dfy2wjvddbvwcywmhvfcqc7sxpa27-json-c-0.13.1-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2b1rg11zgildaa7mf7rdrc9v47iwpapp-json-c-0.13.1/lib
patching script interpreter paths in /nix/store/2b1rg11zgildaa7mf7rdrc9v47iwpapp-json-c-0.13.1
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i08dfy2wjvddbvwcywmhvfcqc7sxpa27-json-c-0.13.1-dev/lib
patching script interpreter paths in /nix/store/i08dfy2wjvddbvwcywmhvfcqc7sxpa27-json-c-0.13.1-dev
/nix/store/2b1rg11zgildaa7mf7rdrc9v47iwpapp-json-c-0.13.1
```
