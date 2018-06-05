From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.1 -> 3.0.3
Date: Tue, 05 Jun 2018 19:35:19 +0000
Message-ID: <41483.c394833409@nixpkgs.nixlore.dev>
In-Reply-To: <41483@nixpkgs.nixlore.dev>
References: <41483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41483#issuecomment-394833409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41483&attempt_id=f8ff7856-4a95-4594-a8c5-1c3d332620c1)

Attempted: vlc, vlc_qt5

Partial log (click to expand)
```
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3...
postPatchMkspecs
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3
/nix/store/781aa8ffamr8njnz0lcfwspddx8wrv33-vlc-3.0.3
```
