From: "gslin" <gslin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Wed, 27 Oct 2021 03:00:20 +0000
Message-ID: <82959.c952494288@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-952494288
X-GitHub-Login: gslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I am not running Zoom on nixOS, but on flatpak w/ Ubuntu 20.04, with similar issue.  My workaround is to use `QT_XCB_GL_INTEGRATION=xcb_egl` instead of `QT_XCB_GL_INTEGRATION=none` and the video part is working, although some animations become weird.
