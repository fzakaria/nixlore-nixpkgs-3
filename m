From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxic: 0.8.2 -> 0.8.3
Date: Thu, 08 Nov 2018 18:03:10 +0000
Message-ID: <49925.c437098049@nixpkgs.nixlore.dev>
In-Reply-To: <49925@nixpkgs.nixlore.dev>
References: <49925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49925#issuecomment-437098049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49925&attempt_id=02da4b86-f7ab-4233-bcb9-bf17054fbda7)

Attempted: toxic

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3
shrinking /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3/bin/toxic
gzipping man pages under /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3/bin
patching script interpreter paths in /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3
checking for references to /build in /nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3...
/nix/store/355iskpvpwqz0dsp5my879nvlvh0zk1x-toxic-0.8.3
```
