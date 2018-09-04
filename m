From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radare2: 2.8.0 -> 2.9.0, radare2-cutter: 1.7 -> 1.7.1
Date: Tue, 04 Sep 2018 22:36:49 +0000
Message-ID: <46070.c418540045@nixpkgs.nixlore.dev>
In-Reply-To: <46070@nixpkgs.nixlore.dev>
References: <46070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46070#issuecomment-418540045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46070&attempt_id=a3025e5b-d9ee-4b04-b72f-b6d7b8d1f5f9)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/8rj1dmwa90b6wsk4rgjswlp3aqpkskwc-radare2-cutter-1.7.1/bin/Cutter
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rj1dmwa90b6wsk4rgjswlp3aqpkskwc-radare2-cutter-1.7.1/bin
patching script interpreter paths in /nix/store/8rj1dmwa90b6wsk4rgjswlp3aqpkskwc-radare2-cutter-1.7.1
checking for references to /build in /nix/store/8rj1dmwa90b6wsk4rgjswlp3aqpkskwc-radare2-cutter-1.7.1...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/c0b5gg5r14gkdjcclf1p7dbrik4whbaa-radare2-2.9.0
/nix/store/8rj1dmwa90b6wsk4rgjswlp3aqpkskwc-radare2-cutter-1.7.1
```
