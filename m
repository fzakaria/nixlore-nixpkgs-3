From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 09 Jul 2016 08:58:06 +0000
Message-ID: <16730.c231524196@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-231524196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old systems shouldn't be broken, as my old comments #2050 claim that newer fontconfig library doesn't have a problem with old `/etc/fonts`. IIRC our changes only fix the combination of old nix-built binaries on new NixOS. _But the whole 2.11 discussion seems not that much relevant to this PR._
