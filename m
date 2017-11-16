From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Thu, 16 Nov 2017 12:08:29 +0000
Message-ID: <30519.c344904415@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-344904415
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced with slightly different error:

    This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

    Available platform plugins are: minimal, offscreen, vnc, xcb, wayland-org.kde.kwin.qpa.

    Reinstalling the application may fix this problem.

- System: 17.09.2075.ac35504065 (Hummingbird)
- Nix version: 1.11.15
- Sandboxing enabled: no

(I would include nixpkgs version, but I don't actually know how to find that out)
