From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeApplications.konquest: init at 2.4
Date: Fri, 18 May 2018 15:09:41 +0000
Message-ID: <40721.c390237792@nixpkgs.nixlore.dev>
In-Reply-To: <40721@nixpkgs.nixlore.dev>
References: <40721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40721#issuecomment-390237792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40721&attempt_id=7c2fc53d-0e9d-4ac0-82ae-bc964c67547a)

Attempted: kdeApplications.konquest

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx9kadqj9pdgpzbjqn766qrbiabzxgnm-konquest-18.04.1
shrinking /nix/store/sx9kadqj9pdgpzbjqn766qrbiabzxgnm-konquest-18.04.1/bin/konquest
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx9kadqj9pdgpzbjqn766qrbiabzxgnm-konquest-18.04.1/bin
patching script interpreter paths in /nix/store/sx9kadqj9pdgpzbjqn766qrbiabzxgnm-konquest-18.04.1
checking for references to /build in /nix/store/sx9kadqj9pdgpzbjqn766qrbiabzxgnm-konquest-18.04.1...
postPatchMkspecs
postPatchMkspecs
```
