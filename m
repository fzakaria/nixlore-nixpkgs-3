From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ristretto_misbehaves_=E2=80=93_no_image_display,_can't_brow?= =?utf-8?q?se_images?=
Date: Thu, 05 May 2016 10:21:13 +0000
Message-ID: <2946.c217119217@nixpkgs.nixlore.dev>
In-Reply-To: <2946@nixpkgs.nixlore.dev>
References: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946#issuecomment-217119217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that it's because of adding `shared_mime_info` into `systemPackages`.
