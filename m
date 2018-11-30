From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 21:12:44 +0000
Message-ID: <48438.c443341056@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-443341056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=bbb2564b-3f8f-4277-b694-eeda11ba6f05)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w1dj8al32sdyxy0zzvfmgas60m3sz1gk-geoclue-2.5.1-dev
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1dj8al32sdyxy0zzvfmgas60m3sz1gk-geoclue-2.5.1-dev/lib
patching script interpreter paths in /nix/store/w1dj8al32sdyxy0zzvfmgas60m3sz1gk-geoclue-2.5.1-dev
checking for references to /build/ in /nix/store/w1dj8al32sdyxy0zzvfmgas60m3sz1gk-geoclue-2.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/57g427gbjrp9iwx9i9w0akgv9d90839d-geoclue-2.5.1-devdoc
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/57g427gbjrp9iwx9i9w0akgv9d90839d-geoclue-2.5.1-devdoc
checking for references to /build/ in /nix/store/57g427gbjrp9iwx9i9w0akgv9d90839d-geoclue-2.5.1-devdoc...
/nix/store/3kkw0qx4wnf4z4jlp8yrgy3wynj55yd8-geoclue-2.5.1
```
