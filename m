From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 3.0.0 -> 3.0.1
Date: Thu, 20 Sep 2018 22:59:54 +0000
Message-ID: <47020.c423361143@nixpkgs.nixlore.dev>
In-Reply-To: <47020@nixpkgs.nixlore.dev>
References: <47020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47020#issuecomment-423361143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47020&attempt_id=feb492e4-334a-4489-9ab4-8393db15bceb)

Attempted: collectd

Partial log (click to expand)
```
shrinking /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/bin/collectd-nagios
shrinking /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/sbin/collectdmon
shrinking /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/sbin/collectd
gzipping man pages under /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/lib  /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/bin  /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/sbin
patching script interpreter paths in /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0
checking for references to /build in /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0...
moving /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/sbin/* to /nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0/bin
/nix/store/misciknp6h0k6i6z7pw3li0f6kfa0d16-collectd-5.8.0
```
