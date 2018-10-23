From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.9.0 -> 18.10.0
Date: Tue, 23 Oct 2018 15:38:55 +0000
Message-ID: <48887.c432299594@nixpkgs.nixlore.dev>
In-Reply-To: <48887@nixpkgs.nixlore.dev>
References: <48887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48887#issuecomment-432299594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48887&attempt_id=b9a3f257-0bcb-4a97-95b0-2bd9cea85f48)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0/bin/smplayer
shrinking /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0/bin/simple_web_server
gzipping man pages under /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0/bin
patching script interpreter paths in /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0
checking for references to /build in /nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/6b0hf9gqnq9cbqyd2c47x3wih536pz5w-smplayer-18.10.0
```
