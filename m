From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-index: backport version bump and build fix
Date: Thu, 25 Oct 2018 15:39:54 +0000
Message-ID: <49109.c433101059@nixpkgs.nixlore.dev>
In-Reply-To: <49109@nixpkgs.nixlore.dev>
References: <49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49109#issuecomment-433101059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49109&attempt_id=011bb1dd-3def-477c-8c54-33434959b571)

Attempted: nix-index

Partial log (click to expand)
```

test result: ok. 7 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/am8nqrj09kz5pv5cfp8ryp8vqh3334j3-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/am8nqrj09kz5pv5cfp8ryp8vqh3334j3-nix-index-0.1.2
/nix/store/am8nqrj09kz5pv5cfp8ryp8vqh3334j3-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/am8nqrj09kz5pv5cfp8ryp8vqh3334j3-nix-index-0.1.2
```
