From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ristretto_misbehaves_=E2=80=93_no_image_display,_can't_brow?= =?utf-8?q?se_images?=
Date: Thu, 05 May 2016 11:46:46 +0000
Message-ID: <2946.c217134463@nixpkgs.nixlore.dev>
In-Reply-To: <2946@nixpkgs.nixlore.dev>
References: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946#issuecomment-217134463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the icons it should be enough to add `hicolor_icon_theme` to `systemPackages`. Many apps implicitly rely on these to be pulled by some DE, similarly to standard distros. Changing wallpapers is a completely DE-specific action, I believe.
