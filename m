From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sun, 26 Aug 2018 19:06:44 +0000
Message-ID: <45633.c416061221@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-416061221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45633&attempt_id=c2be1f3b-609d-48c6-bdd8-a0258ef5a662)

Attempted: haskellPackages.hunspell-hs

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dxaxybp9qrhyxj8ci5nxja4h5qjk0qn-hunspell-hs-0.1.0.0/lib
patching script interpreter paths in /nix/store/8dxaxybp9qrhyxj8ci5nxja4h5qjk0qn-hunspell-hs-0.1.0.0
checking for references to /build in /nix/store/8dxaxybp9qrhyxj8ci5nxja4h5qjk0qn-hunspell-hs-0.1.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/a69dcdpg0zf7k09nynn00pgs1ag10khf-hunspell-hs-0.1.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a69dcdpg0zf7k09nynn00pgs1ag10khf-hunspell-hs-0.1.0.0-doc
checking for references to /build in /nix/store/a69dcdpg0zf7k09nynn00pgs1ag10khf-hunspell-hs-0.1.0.0-doc...
/nix/store/8dxaxybp9qrhyxj8ci5nxja4h5qjk0qn-hunspell-hs-0.1.0.0
```
