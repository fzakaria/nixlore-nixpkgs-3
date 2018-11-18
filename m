From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Sun, 18 Nov 2018 17:29:55 +0000
Message-ID: <50612.c439710252@nixpkgs.nixlore.dev>
In-Reply-To: <50612@nixpkgs.nixlore.dev>
References: <50612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50612#issuecomment-439710252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50612&attempt_id=00595b34-cf77-4c24-9eae-dbc18f36b6cb)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4...
postPatchMkspecs
/nix/store/rydhnc4x5p7gmzsnxnnyvzawsy9prlz5-vlc-3.0.4
```
