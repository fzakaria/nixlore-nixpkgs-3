From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tsshd: 0.1.11 -> 0.1.12
Date: Tue, 29 Dec 2026 07:58:37 +0000
Message-ID: <608055.c8178757793@nixpkgs.nixlore.dev>
In-Reply-To: <608055@nixpkgs.nixlore.dev>
References: <608055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608055#issuecomment-8178757793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it looks like this bump [broke x86_64-darwin](https://hydra.nixos.org/build/358961179#tabs-buildsteps), though interest in that one is dying probably.  (I noticed just by accident.)
