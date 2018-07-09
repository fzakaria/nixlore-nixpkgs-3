From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sip: 4.19.6 -> 4.19.8
Date: Mon, 09 Jul 2018 00:06:37 +0000
Message-ID: <42917.c403327917@nixpkgs.nixlore.dev>
In-Reply-To: <42917@nixpkgs.nixlore.dev>
References: <42917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42917#issuecomment-403327917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42917&attempt_id=35b0b844-7126-4b7b-aa07-ecc9101bf601)

Attempted: python27Packages.sip, python36Packages.sip

Partial log (click to expand)
```
cp -f /private/tmp/nix-build-python3.6-sip-4.19.8.drv-0/sip-4.19.8/sip.pyi /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8/lib/python3.6/site-packages/sip.pyi
make[1]: Leaving directory '/private/tmp/nix-build-python3.6-sip-4.19.8.drv-0/sip-4.19.8/siplib'
cp -f sipconfig.py /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8/lib/python3.6/site-packages/sipconfig.py
cp -f /private/tmp/nix-build-python3.6-sip-4.19.8.drv-0/sip-4.19.8/sipdistutils.py /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8/lib/python3.6/site-packages/sipdistutils.py
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8/lib  /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8/bin
patching script interpreter paths in /nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8
/nix/store/vskwv9z94rbgk9sr6b1iqlbxl5agmmlp-python2.7-sip-4.19.8
/nix/store/577myka64nnqpf78qm0j9czf83qjgix8-python3.6-sip-4.19.8
```
