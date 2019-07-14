From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.49.1_=E2=86=92_0.50.1?=
Date: Sun, 14 Jul 2019 21:00:24 +0000
Message-ID: <57767.c511234992@nixpkgs.nixlore.dev>
In-Reply-To: <57767@nixpkgs.nixlore.dev>
References: <57767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57767#issuecomment-511234992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I posted is the result of https://github.com/mesonbuild/meson/issues/5502. Your issue produces similar error message but for a different reason (enabling of all features in https://github.com/NixOS/nixpkgs/pull/63493).

Kanshi is probably only mentioned because it was building at the same time a package producing the error failed.

The error is probably caused by sway or related package in the overlay, as you suggest. The overlay needs to be updated in line with #63493 as described in https://discourse.nixos.org/t/psa-meson-now-building-all-auto-detected-features/3271.
