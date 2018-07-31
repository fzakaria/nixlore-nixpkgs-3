From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.2 -> 0.24.4
Date: Tue, 31 Jul 2018 09:51:11 +0000
Message-ID: <44258.c409163562@nixpkgs.nixlore.dev>
In-Reply-To: <44258@nixpkgs.nixlore.dev>
References: <44258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44258#issuecomment-409163562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44258&attempt_id=31171ce1-a35b-4141-810d-ffb23ab1a687)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
cp build/release/stable /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4
shrinking /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4/bin/stable
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4
checking for references to /build in /nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4...
/nix/store/cnanxy626w5bg95idxvvxvwps45yscki-ponyc-0.24.4
/nix/store/r2vbygniabi6wvn56ff5kv62b9dqspb2-pony-stable-0.1.4
```
