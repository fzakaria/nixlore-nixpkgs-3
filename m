From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.2.3 -> 5.2.4
Date: Sat, 22 Sep 2018 16:29:24 +0000
Message-ID: <47126.c423756035@nixpkgs.nixlore.dev>
In-Reply-To: <47126@nixpkgs.nixlore.dev>
References: <47126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47126#issuecomment-423756035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47126&attempt_id=8dbb8750-b9d9-46e4-a7d5-a70814d413bc)

Attempted: hydra, awesome, vlc

Partial log (click to expand)
```
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3...
postPatchMkspecs
/nix/store/lz6b43lqlx9jf4pad4944sbcl343xk3f-hydra-2018-08-07
/nix/store/p5c34dm9w6pmnqpk74nwbrd1bglybknf-awesome-4.2
/nix/store/nxzki0r4dncm0hpx1p3116q7sf7lri05-vlc-3.0.3
```
