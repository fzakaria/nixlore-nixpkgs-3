From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.4.2 -> 1.5.0
Date: Fri, 28 Sep 2018 20:30:55 +0000
Message-ID: <47035.c425557268@nixpkgs.nixlore.dev>
In-Reply-To: <47035@nixpkgs.nixlore.dev>
References: <47035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47035#issuecomment-425557268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47035&attempt_id=3ff3381d-ca77-4cd9-8269-cc7a71c43ec4)

Attempted: facter, libwhereami, cpp-hocon

Partial log (click to expand)
```
shrinking /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4/lib/libfacter.so.3.11.4
shrinking /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4/bin/facter
gzipping man pages under /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4/lib  /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4/bin
patching script interpreter paths in /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4
checking for references to /build in /nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4...
/nix/store/siyq848m8f8m3r5jipn1dfx0bb22shb7-facter-3.11.4
/nix/store/zb5yy4xkaqxr58jzl1wskm5jgd4lscl1-libwhereami-0.2.0
/nix/store/1lbiiycyqvgqz0rjczck447xf7mgmsfb-cpp-hocon-0.1.7
```
