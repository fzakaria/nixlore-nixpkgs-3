From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.i3ipc: 1.4.0 -> 1.5.1
Date: Wed, 24 Oct 2018 15:34:27 +0000
Message-ID: <49027.c432708694@nixpkgs.nixlore.dev>
In-Reply-To: <49027@nixpkgs.nixlore.dev>
References: <49027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49027#issuecomment-432708694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49027&attempt_id=77930920-3775-4459-a48b-4d2efafafd55)

Attempted: python36Packages.i3ipc

Partial log (click to expand)
```
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
> Internal error:   Could not resolve keysym XF86WWAN
> Internal error:   Could not resolve keysym XF86RFKill
> Internal error:   Could not resolve keysym XF86Keyboard
Errors from xkbcomp are not fatal to the X server
pytestcachePhase
/nix/store/jhv8w81kmvik7nnmp84smjpxldngicvy-python3.6-i3ipc-1.5.1
```
