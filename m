From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.4
Date: Tue, 23 Oct 2018 11:00:02 +0000
Message-ID: <48872.c432200619@nixpkgs.nixlore.dev>
In-Reply-To: <48872@nixpkgs.nixlore.dev>
References: <48872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48872#issuecomment-432200619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48872&attempt_id=76277961-4757-4108-adfe-1f5e735d7023)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4...
wrapping `/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/bin/.xpra_signal_listener-wrapped'...
wrapping `/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/bin/.xpra_browser-wrapped'...
wrapping `/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4/bin/.xpra-wrapped'...
/nix/store/13qyh3v2zy5d4c2lxnd8jdf9l7r8lkzw-xpra-2.4
```
