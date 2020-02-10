From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Mon, 10 Feb 2020 06:45:29 +0000
Message-ID: <79391.c583979375@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-583979375
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, done.  I don't expect there will _immediately_ be human time for stabilizing yet another glibc bump anyway.  (We haven't really fixed the previous one yet.)

EDIT: I had reduced the scheduling shares on that jobset some days ago, so the impact hopefully wasn't too large.
