From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_6: init at 3.6.1
Date: Tue, 25 Sep 2018 02:14:27 +0000
Message-ID: <47307.c424184384@nixpkgs.nixlore.dev>
In-Reply-To: <47307@nixpkgs.nixlore.dev>
References: <47307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47307#issuecomment-424184384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47307&attempt_id=bedfb4a7-589f-4e16-9a8f-8f1eeb198676)

Attempted: protobuf, protobuf3_6

Partial log (click to expand)
```
shrinking /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/bin/protoc
shrinking /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/lib/libprotoc.so.17.0.0
shrinking /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/lib/libprotobuf.so.17.0.0
shrinking /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/lib/libprotobuf-lite.so.17.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/lib  /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1/bin
patching script interpreter paths in /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1
checking for references to /build in /nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1...
/nix/store/mk8g15n730bhx0br14bf6xcw8m25k18b-protobuf-3.4.1
/nix/store/xwb7v6vkg2i1rd7dqiqc0asbsc13c4bk-protobuf-3.6.1
```
