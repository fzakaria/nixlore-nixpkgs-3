From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Thu, 19 Jun 2014 18:35:17 +0000
Message-ID: <2999.c46599291@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-46599291
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In most cases the classification is trivial (no need to set anything extra, as it's free which implies redistributable). If we link to direct version, the link will disappear when they update it. I'd link to generic version like [zlib]. That might get wrong if they update to a different version than we do and the project relicenses in-between, but that's such an improbable thing to happen...

[zlib] http://metadata.ftp-master.debian.org/changelogs/main/z/zlib/testing_copyright
