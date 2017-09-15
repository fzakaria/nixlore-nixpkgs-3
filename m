From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Fri, 15 Sep 2017 03:36:07 +0000
Message-ID: <29392.c329671252@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-329671252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Well, the PR is still largely incomplete. I encourage anyone to try to build a package or open a PR against my branch. The main bottleneck for me is the build time so if we can distribute the packages between multiple people we will have Manchester sooner.

@vcunat We will have to update the build files as suggested [upstream](https://github.com/mesonbuild/meson/issues/314#issuecomment-326909424) or patch the binaries as you did in https://github.com/NixOS/nixpkgs/commit/efeef044bef9cdcb7ee8431a8c174a7a20be93c7.
