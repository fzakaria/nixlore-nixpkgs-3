From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes meson for systemd-boot AArch64 cross-build
Date: Wed, 22 May 2019 01:28:14 +0000
Message-ID: <61847.c494617015@nixpkgs.nixlore.dev>
In-Reply-To: <61847@nixpkgs.nixlore.dev>
References: <61847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61847#issuecomment-494617015
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's incorrect for x86_64 as well? ```parsed.cpu.family``` gives x86 but it looks like meson expected x86_64.
