From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 22:15:38 +0000
Message-ID: <45679.c416386690@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416386690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=f779505f-96ec-4faf-8ec4-1c4f1ef5fcc3)

Attempted: boost162

Partial log (click to expand)
```
shrinking /nix/store/2h2z5dr01vzywaq5fgm417dqk9q2xn86-boost-1.62.0/lib/libboost_random.so.1.62.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2h2z5dr01vzywaq5fgm417dqk9q2xn86-boost-1.62.0/lib
patching script interpreter paths in /nix/store/2h2z5dr01vzywaq5fgm417dqk9q2xn86-boost-1.62.0
checking for references to /build in /nix/store/2h2z5dr01vzywaq5fgm417dqk9q2xn86-boost-1.62.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/j5ixhirxrvyqc4h18c4hx8mp05f1byib-boost-1.62.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j5ixhirxrvyqc4h18c4hx8mp05f1byib-boost-1.62.0-dev
checking for references to /build in /nix/store/j5ixhirxrvyqc4h18c4hx8mp05f1byib-boost-1.62.0-dev...
/nix/store/2h2z5dr01vzywaq5fgm417dqk9q2xn86-boost-1.62.0
```
