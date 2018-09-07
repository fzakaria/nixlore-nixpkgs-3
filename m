From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Fri, 07 Sep 2018 07:50:12 +0000
Message-ID: <46299.c419354264@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-419354264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=487015e7-1a25-4ffa-b58d-23470d990614)

Attempted: capnproto

Partial log (click to expand)
```
shrinking /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib/libcapnp-json-0.7.0.so
shrinking /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib/libkj-async-0.7.0.so
shrinking /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib/libkj-test-0.7.0.so
shrinking /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib/libcapnp-rpc-0.7.0.so
shrinking /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib/libkj-http-0.7.0.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/lib  /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0/bin
patching script interpreter paths in /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0
checking for references to /build in /nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0...
/nix/store/qvh82xps03kypqi0fi3hrflpnli895kh-capnproto-0.7.0
```
