From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't add HOSTCC to PATH during build
Date: Mon, 12 Feb 2018 10:11:15 +0000
Message-ID: <34882.c364878788@nixpkgs.nixlore.dev>
In-Reply-To: <34882@nixpkgs.nixlore.dev>
References: <34882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34882#issuecomment-364878788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also fixes the regressed build of `linuxPackages_hardened.dpdk` and probably most other failures in that set.
