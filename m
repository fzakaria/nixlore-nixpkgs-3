From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Thu, 01 Aug 2019 15:27:10 +0000
Message-ID: <65360.c517336422@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-517336422
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will update with the accepted-by-upstream patch.

 * http://source.netsurf-browser.org/netsurf.git/commit/?id=87177d8aa109206d131e0d80a2080ce55dab01c7

This means that we can decisively drop the nixos-specific wrapper with `--ca_bundle` (which I already didn't really like), and no need to add specifics for curl elsewhere.
