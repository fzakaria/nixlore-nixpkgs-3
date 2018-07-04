From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.10.0 -> 0.11.0
Date: Wed, 04 Jul 2018 21:53:29 +0000
Message-ID: <43034.c402564091@nixpkgs.nixlore.dev>
In-Reply-To: <43034@nixpkgs.nixlore.dev>
References: <43034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43034#issuecomment-402564091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43034&attempt_id=fc731355-3440-4788-ae3e-5e42a17e9f80)

Attempted: createrepo_c

Partial log (click to expand)
```
shrinking /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/bin/mergerepo_c
shrinking /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/bin/sqliterepo_c
shrinking /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/@PYTHON_INSTALL_DIR@/createrepo_c/_createrepo_c.so
gzipping man pages under /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/lib64  /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/bin
patching script interpreter paths in /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0
checking for references to /build in /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0...
moving /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/lib64/* to /nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0/lib
/nix/store/japb72abhyigv3na7jb2jnslg4m5lvks-createrepo_c-0.11.0
```
