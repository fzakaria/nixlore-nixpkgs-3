From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:17:24 +0000
Message-ID: <43457.c404713623@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404713623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=e9b4024d-736f-44bc-a6ad-49658312a19a)

Attempted: abc-verifier

Partial log (click to expand)
```
[100%] Built target abc
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08
shrinking /nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08/bin/abc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08/bin
patching script interpreter paths in /nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08
checking for references to /build in /nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08...
/nix/store/lpfbfbpg7ixs3ip0wd7fhlkwwcx616wf-abc-verifier-2018-07-08
```
