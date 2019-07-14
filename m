From: "Miaourt" <Miaourt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.49.1_=E2=86=92_0.50.1?=
Date: Sun, 14 Jul 2019 20:46:51 +0000
Message-ID: <57767.c511234153@nixpkgs.nixlore.dev>
In-Reply-To: <57767@nixpkgs.nixlore.dev>
References: <57767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57767#issuecomment-511234153
X-GitHub-Login: Miaourt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have misinterpreted the issue, yet I can't copy nor pipe my terminal output because full noob here @.@ but the "builder" failing after all theses error mention "kanshi", sorry very unfamiliar with Nix

I'm using some kind of overlay, from [nixpkgs-wayland](https://github.com/colemickens/nixpkgs-wayland), but the error is totally the same than the one you posted [here](https://github.com/NixOS/nixpkgs/pull/57767#issuecomment-502843839) (edited to be the exact same than mine) :

```
Did not find CMake 'cmake'
Found CMake: NO
Dependency scdoc found: NO (tried pkgconfig)

meson.build:52:0: ERROR: Dependency "scdoc" not found, tried pkgconfig
```
It's totally unrelated it seem, like you said, but this is the only place where I see a similar issue and I don't know where to dig more to fix this error I have.

Is there a place more fit to this kind of support than a pull request ?
