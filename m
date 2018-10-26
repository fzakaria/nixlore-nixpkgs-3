From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.{categories,derive}: Use upstream instead of forks
Date: Fri, 26 Oct 2018 10:40:27 +0000
Message-ID: <49143.c433366637@nixpkgs.nixlore.dev>
In-Reply-To: <49143@nixpkgs.nixlore.dev>
References: <49143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49143#issuecomment-433366637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49143&attempt_id=45cc811a-05f1-4059-a0ff-f23840786739)

Attempted: idrisPackages.derive, idrisPackages.categories

Partial log (click to expand)
```
Warning: Ignoring empty or non-existing namespace 'Derive.Kit'
Warning: Ignoring empty or non-existing namespace 'Derive.ShowTests'
post-installation fixup
moving /nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02/doc to /nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02
checking for references to /build in /nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02...
/nix/store/339cndax136pjbz8vv31gr69lpxic4ca-idris-derive-2018-07-02
/nix/store/bw7myf24fzhxv66hjhh6s5afhvxcf3hg-idris-categories-2018-07-02
```
