From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 22 May 2018 07:09:21 +0000
Message-ID: <35482.c390885885@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-390885885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=2048ed42-6a7a-48b7-a28e-e7cdb80617af)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a
shrinking /nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a/bin/rrootage
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a
checking for references to /build in /nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a...
/nix/store/h92gsy48lv442hsga8dyfxzzcdnbk5wn-bulletml-0.0.6
/nix/store/hnf9lqjds04h4k8zdywqjg97mmnzh4n6-rrootage-0.23a
```
