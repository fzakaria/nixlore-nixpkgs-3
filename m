From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:03:26 +0000
Message-ID: <43457.c404711862@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404711862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=afc8f8ee-ae29-4dae-b91f-121b73efc43a)

Attempted: abc-verifier

Partial log (click to expand)
```
Scanning dependencies of target abc
[100%] Building C object CMakeFiles/abc.dir/src/base/main/main.c.o
[100%] Linking CXX executable abc
[100%] Built target abc
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yd3iq98n8nmaicq3hm5y9diyla9k8qw7-abc-verifier-2018-07-08/bin
patching script interpreter paths in /nix/store/yd3iq98n8nmaicq3hm5y9diyla9k8qw7-abc-verifier-2018-07-08
/nix/store/yd3iq98n8nmaicq3hm5y9diyla9k8qw7-abc-verifier-2018-07-08
```
