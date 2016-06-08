From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_haskellPackages.timezone-series:_Add_support_fo?= =?utf-8?q?r_time-1.6_-_applied_p=E2=80=A6?=
Date: Wed, 08 Jun 2016 21:47:41 +0000
Message-ID: <16080.c224739637@nixpkgs.nixlore.dev>
In-Reply-To: <16080@nixpkgs.nixlore.dev>
References: <16080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16080#issuecomment-224739637
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't check patches into the Nixpkgs repository unless absolutely necessary. It's much better to download that file as part of the build from github, i.e. with `fetchpatch`.
