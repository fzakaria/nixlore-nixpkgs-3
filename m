From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Fri, 12 Oct 2018 17:30:27 +0000
Message-ID: <48276.c429401394@nixpkgs.nixlore.dev>
In-Reply-To: <48276@nixpkgs.nixlore.dev>
References: <48276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48276#issuecomment-429401394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48276&attempt_id=2ee57b46-6319-4926-9ed9-b44e2558e01e)

Attempted: nix-index

Partial log (click to expand)
```

test result: ok. 7 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/30ik0svvmdbc4nm9227jkylb7zcbwday-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/30ik0svvmdbc4nm9227jkylb7zcbwday-nix-index-0.1.2
/nix/store/30ik0svvmdbc4nm9227jkylb7zcbwday-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/30ik0svvmdbc4nm9227jkylb7zcbwday-nix-index-0.1.2
```
