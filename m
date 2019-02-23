From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix cross-build
Date: Sat, 23 Feb 2019 09:29:41 +0000
Message-ID: <56235.c466632965@nixpkgs.nixlore.dev>
In-Reply-To: <56235@nixpkgs.nixlore.dev>
References: <56235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56235#issuecomment-466632965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: as written, this shouldn't cause any rebuild for non-cross, so I'd expect to merge to master directly.  EDIT: In particular, only the failing builds should get rebuilt.
