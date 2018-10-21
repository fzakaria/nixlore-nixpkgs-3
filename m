From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.7 -> 0.99.8
Date: Sun, 21 Oct 2018 08:56:53 +0000
Message-ID: <47527.c431651111@nixpkgs.nixlore.dev>
In-Reply-To: <47527@nixpkgs.nixlore.dev>
References: <47527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47527#issuecomment-431651111
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of it, 0.99.8 has regressions with [accessing udev events](https://gitlab.freedesktop.org/upower/upower/commit/fe356951a9d45fee73036aaa72661f0319dffba3) and [keyboard backlight support](https://gitlab.freedesktop.org/upower/upower/commit/0a9d9ab4949effb20e77aa52e7b4ee07e776fc0d).

One alternative ([taken from Arch](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/upower)) would be to `fetchgit` and `fetchpatch` from the repo clone at https://cgit.freedesktop.org/upower/
