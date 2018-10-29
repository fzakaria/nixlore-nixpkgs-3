From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Mon, 29 Oct 2018 23:50:23 +0000
Message-ID: <49080.c434122160@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-434122160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=57b250a6-9851-419d-aed0-ce0c9ad2cf26)

Attempted: hybridreverb2

Partial log (click to expand)
```
remote: Total 2793 (delta 558), reused 854 (delta 259), pack-reused 0
Receiving objects: 100% (2793/2793), 8.82 MiB | 6.60 MiB/s, done.
Resolving deltas: 100% (558/558), done.
From https://github.com/jpcima/JUCE
 * branch            develop+lv2-HybridReverb2 -> FETCH_HEAD
 * [new branch]      develop+lv2-HybridReverb2 -> origin/develop+lv2-HybridReverb2
Switched to a new branch 'fetchgit'
removing `.git'...
cannot build derivation '/nix/store/6q2q1lj68znbzzk6yasvh7pkpd8dq3jx-HybridReverb2-2.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6q2q1lj68znbzzk6yasvh7pkpd8dq3jx-HybridReverb2-2.1.1.drv' failed
```
