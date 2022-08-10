From: "em-winterschon" <em-winterschon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Wed, 10 Aug 2022 19:37:59 +0000
Message-ID: <82959.c1211183197@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-1211183197
X-GitHub-Login: em-winterschon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
export QT_XCB_GL_INTEGRATION=none
```
Doesn't fix the issue with Zoom 5.11.x or any of the recent Nvidia drivers, where as version 5.10.x worked flawlessly. Setting `QT_XCB_GL_INTEGRATION` simply disables video entirely and though I can join a meeting with audio that's not exactly a valid fix.
