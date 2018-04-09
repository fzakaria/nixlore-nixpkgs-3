From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 13:46:13 +0000
Message-ID: <38119.c379757507@nixpkgs.nixlore.dev>
In-Reply-To: <38119@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#issuecomment-379757507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38119&attempt_id=a46a4f11-e96f-45f4-8cc8-db0f1fd18598)

Attempted: tachyon

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2
shrinking /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2/bin/tachyon
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2/lib  /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2/bin
patching script interpreter paths in /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-tachyon-0.99b2.drv-0 in /nix/store/0sfkl0ik52pnnrlg4ycmklqh798f18qz-tachyon-0.99b2...
```
