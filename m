From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Tue, 14 Nov 2017 18:25:01 +0000
Message-ID: <29392.c344351401@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-344351401
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Apparently, changing the primary mouse button or the mouse speed does not work either. Though this is not GNOME regression, I was able to reproduce it with 3.24 on nixos-unstable. That means the [`extraGSettingsOverrides` bug](https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-343368926) is the only remaining regression.
