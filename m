From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.3 -> 0.12
Date: Thu, 30 Aug 2018 15:56:18 +0000
Message-ID: <45791.c417370940@nixpkgs.nixlore.dev>
In-Reply-To: <45791@nixpkgs.nixlore.dev>
References: <45791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45791#issuecomment-417370940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45791&attempt_id=cd1d6022-5905-4c49-893e-6575eb08b3e5)

Attempted: umockdev

Partial log (click to expand)
```
shrinking /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/lib/libumockdev-preload.so.0.0.0
shrinking /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/lib/libumockdev.so.0.3.0
shrinking /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/bin/umockdev-record
shrinking /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/bin/umockdev-run
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/lib  /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/bin
patching script interpreter paths in /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12
/nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12...
/nix/store/8sn1bbgs82yhfnpprrw70r79jg465223-umockdev-0.12
```
