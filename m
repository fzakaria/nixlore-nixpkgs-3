From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome=5Fmplayer:_1.0.4_=E2=86=92_1.0.9?=
Date: Wed, 03 Jan 2018 02:02:21 +0000
Message-ID: <33314.r86286727@nixpkgs.nixlore.dev>
In-Reply-To: <33314@nixpkgs.nixlore.dev>
References: <33314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33314#pullrequestreview-86286727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
   ^~~~
libmpdemux/demux_mov.c:2203:5: note: ...this statement, but the latter is misleadingly indented as if it is guarded by the 'else'
     ++trak->pos;
     ^~
builder for '/nix/store/znwmpjs0lyyl107kx4bs7hl23a81jnl7-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/h79nfb33gf59vv34nli2qnrhyp75zjgj-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls471gq771zv986r4085r8fncdrnsp0p-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g7x311wb2m6l5jgq7h1m7qp4jm4kncwm-gmtk-1.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/42bskcasskm7b2ijjsfgfy5xrfk4x7vk-gnome-mplayer-1.0.9.drv': 2 dependencies couldn't be built
error: build of '/nix/store/42bskcasskm7b2ijjsfgfy5xrfk4x7vk-gnome-mplayer-1.0.9.drv' failed
```
