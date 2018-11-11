From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Sun, 11 Nov 2018 14:00:35 +0000
Message-ID: <49138.c437672513@nixpkgs.nixlore.dev>
In-Reply-To: <49138@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#issuecomment-437672513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49138&attempt_id=44804a69-e673-482e-b632-e8fa6d48aac3)

Attempted: altcoins.wownero

Partial log (click to expand)
```
shrinking /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin/wownero-blockchain-import
shrinking /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin/wownerod
shrinking /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin/wownero-gen-trusted-multisig
shrinking /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin/wownero-wallet-cli
shrinking /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin/wownero-wallet-rpc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/lib  /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0/bin
patching script interpreter paths in /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0
checking for references to /build in /nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0...
/nix/store/520p3122v2gwxcvl0vapmdqq5g0r6z6h-wownero-0.4.0.0
```
