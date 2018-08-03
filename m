From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ams-lv2: use python3
Date: Fri, 03 Aug 2018 16:31:43 +0000
Message-ID: <44412.c410307363@nixpkgs.nixlore.dev>
In-Reply-To: <44412@nixpkgs.nixlore.dev>
References: <44412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44412#issuecomment-410307363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44412&attempt_id=a7e3b340-8a44-437b-addc-c1d190569309)

Attempted: ams-lv2

Partial log (click to expand)
```
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/seq_8.so
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/seq_12.so
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/mixer_4ch.so
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/lfo2_tempo_gui.so
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/vcenvii.so
shrinking /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib/lv2/ams.lv2/lfo.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1/lib
patching script interpreter paths in /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1
checking for references to /build in /nix/store/ca1a26fsrwzvx4zmq3q6z9ajiaia8m70-ams-lv2-1.2.1...
```
