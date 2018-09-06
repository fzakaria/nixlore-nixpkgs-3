From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: cleanup gmpy[2], add phe
Date: Thu, 06 Sep 2018 08:29:41 +0000
Message-ID: <46126.c419010331@nixpkgs.nixlore.dev>
In-Reply-To: <46126@nixpkgs.nixlore.dev>
References: <46126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46126#issuecomment-419010331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46126&attempt_id=b2a89fa3-5e4c-4fd6-986b-89f1bf705bab)

Attempted: python3Packages.phe

Partial log (click to expand)
```
  The script pheutil is installed in '/nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed phe-1.4.0
/private/tmp/nix-build-python3.6-phe-1.4.0.drv-0/phe-1.4.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0/lib  /nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0/bin
patching script interpreter paths in /nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0
wrapping `/nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0/bin/pheutil'...
/nix/store/hc5ca22pc7skjkk8b7g4h4bpfq3lcxcx-python3.6-phe-1.4.0
```
