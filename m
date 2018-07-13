From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 02:58:46 +0000
Message-ID: <43457.c404711166@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404711166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=64b0443d-ec53-4bf1-8355-60843a81775b)

Attempted: abc-verifier

Partial log (click to expand)
```
[100%] Built target abc
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08
shrinking /nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08/bin/abc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08/bin
patching script interpreter paths in /nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08
checking for references to /build in /nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08...
/nix/store/0i7chzzmbrfhdryvn9w0kxhr2h8j78np-abc-verifier-2018-07-08
```
