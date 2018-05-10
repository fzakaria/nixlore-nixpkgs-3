From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.0.4 -> 0.16.0.5
Date: Thu, 10 May 2018 15:35:17 +0000
Message-ID: <40285.c388091100@nixpkgs.nixlore.dev>
In-Reply-To: <40285@nixpkgs.nixlore.dev>
References: <40285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40285#issuecomment-388091100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40285&attempt_id=ad56abc0-d5ff-4cf3-a448-3686251f36a7)

Attempted: particl-core

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.0.5.drv-0/particl-core-0.16.0.5'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.0.5.drv-0/particl-core-0.16.0.5'
post-installation fixup
gzipping man pages under /nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5/lib  /nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5/bin
patching script interpreter paths in /nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5
/nix/store/32q5a09si2ybxgjq7bps40hjcxlmyx9v-particl-core-0.16.0.5
```
