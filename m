From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: init at 2017-04-10
Date: Sun, 28 Jan 2018 23:14:15 +0000
Message-ID: <33253.r92069971@nixpkgs.nixlore.dev>
In-Reply-To: <33253@nixpkgs.nixlore.dev>
References: <33253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33253#pullrequestreview-92069971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33253)

Partial log (click to expand)
```
[LD] hash_extender_test
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10
shrinking /nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10/bin/hash_extender
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10/bin 
patching script interpreter paths in /nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10
checking for references to /tmp/nix-build-hash_extender-2017-04-10.drv-0 in /nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10...
/nix/store/mqnwzp9rc5pl8lz5xbxwcy6m3f5farmw-hash_extender-2017-04-10
```
