From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_gimp:_2.10.12_=E2=86=92_2.10.14?=
Date: Sun, 03 Nov 2019 17:59:48 +0000
Message-ID: <72386.c549162439@nixpkgs.nixlore.dev>
In-Reply-To: <72386@nixpkgs.nixlore.dev>
References: <72386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72386#issuecomment-549162439
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-index generates it's database based on the derivations for your system, ie. darwin only packages won't be indexed on linux (by default?).
As a general rule of thumb, if you see camel case in headers it's probably a framework.
