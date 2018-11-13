From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 13 Nov 2018 11:27:46 +0000
Message-ID: <45950.c438232935@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438232935
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds passes locally for me;
- `arelle`
- `atlas`
- `openscad`
- `python27Packages.django_pipeline`
- `python27Packages.pyparted`
- `python36Packages.dlib`
- `python27Packages.clustershell`
- `libretro.mame` haven't finished building yet, but pretty sure I'm past the point of fau

[`deepin.dde-api`](https://hydra.nixos.org/build/83991895) is fixed by [upstream patch](https://github.com/linuxdeepin/go-gir-generator/commit/a7ab229201e28d1be727f5021b3588fa4a1acf5f) of `deepin.go-gir-generator`,

So there's only one remaining failure (for x86_linux):

- [`mikutter`](https://hydra.nixos.org/build/84011366) @midchildan if you want to take a look at it, I wouldn't consider this a blocker though

I'm currently using this branch on live hardware and haven't seen any problems. So hopefully we should be able to merge soon.
