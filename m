From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Wed, 05 Feb 2020 13:04:12 +0000
Message-ID: <66528.c582397366@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-582397366
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, typo; pushed as cf242659fe8.  First x86_64 binaries should [start compiling today](https://hydra.nixos.org/eval/1568809); the rest when staging-next get rotated.

@lblasc: it's a bit unlucky that it was a difficult case and took us so much time &ndash; about half a year.  Usually changes aren't so cumbersome, even mass rebuilds get merged basically every week.
