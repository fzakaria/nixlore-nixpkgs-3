From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:29:55 +0000
Message-ID: <35658.c368674137@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368674137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=417a97f7-1708-4ddd-97e3-f95c6f97132b)

Partial log (click to expand)
```
shrinking /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/bin/avropipe
shrinking /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/bin/avrocat
shrinking /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/bin/avromod
shrinking /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/bin/avroappend
shrinking /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/lib/libavro.so.23.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/lib  /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2/bin 
patching script interpreter paths in /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2
checking for references to /tmp/nix-build-avro-c-1.8.2.drv-0 in /nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2...
/nix/store/559ihh1ll4hary7p12w2fb05ym72il01-avro-c-1.8.2
```
