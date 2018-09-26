From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.3 -> 3.0.4
Date: Wed, 26 Sep 2018 21:15:50 +0000
Message-ID: <47406.c424872411@nixpkgs.nixlore.dev>
In-Reply-To: <47406@nixpkgs.nixlore.dev>
References: <47406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47406#issuecomment-424872411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47406&attempt_id=8ca0cc04-fa8a-419f-a7ac-99c6f4bff7f5)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4...
postPatchMkspecs
/nix/store/na110kx59n7hbbs4xrjnpb2y9yaz4mdb-vlc-3.0.4
```
