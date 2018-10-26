From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: 0.6.1 -> 0.7.0
Date: Fri, 26 Oct 2018 08:24:44 +0000
Message-ID: <49135.c433329033@nixpkgs.nixlore.dev>
In-Reply-To: <49135@nixpkgs.nixlore.dev>
References: <49135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49135#issuecomment-433329033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49135&attempt_id=dae6c3ee-b093-4405-9706-fb510adeaad9)

Attempted: soapysdr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0
shrinking /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/lib/python3.6/site-packages/_SoapySDR.so
shrinking /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/lib/libSoapySDR.so.0.7.0
shrinking /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/bin/SoapySDRUtil
gzipping man pages under /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/lib  /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0/bin
patching script interpreter paths in /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0
checking for references to /build in /nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0...
/nix/store/mj1m26vgva39p7ynkn423vbxqgghfi20-soapysdr-0.7.0
```
