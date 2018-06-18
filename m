From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: Fixes build with fribidi version 1.0
Date: Mon, 18 Jun 2018 10:08:30 +0000
Message-ID: <42130.c398006214@nixpkgs.nixlore.dev>
In-Reply-To: <42130@nixpkgs.nixlore.dev>
References: <42130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42130#issuecomment-398006214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42130&attempt_id=ba83a922-8e48-4dd6-a428-95a1e1cbfad6)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3...
postPatchMkspecs
/nix/store/kpx81gm0k4068zwv6x7hw1rir43ajiz0-vlc-3.0.3
```
