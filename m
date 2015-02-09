From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 08:34:40 +0000
Message-ID: <6166.c73473234@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73473234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303: noone prevents interested people from merging staging (or a slightly older version of it) as soon as most of it is rebuilt. Typically there aren't any big regressions in that branch.

IMHO most of the delays are just because Hydra needs lots of time to do full rebuilds, which is also helped by staging, because it bulks several mass-rebuild changes in one rebuild.
