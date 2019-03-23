From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 239.20190219 -> 241.20190221
Date: Sat, 23 Mar 2019 01:57:39 +0000
Message-ID: <56184.c475829731@nixpkgs.nixlore.dev>
In-Reply-To: <56184@nixpkgs.nixlore.dev>
References: <56184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56184#issuecomment-475829731
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How close is this PR? `systemd` no longer builds for me because all the debian mirrors have dropped the patch tarball for systemd-239 (`systemd_239-12~bpo9+1.debian.tar.xz`). I see they've updated to work with systemd-241 (`systemd_241-1~bpo9+1.debian.tar.xz`) and apparently dropped the older ones.

This seems like a problem... Would it be safe to work without patches at all temporarily or are they essential for NixOS?
