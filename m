From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LSOF url is broken
Date: Wed, 29 Jul 2015 15:50:03 +0000
Message-ID: <9043.c125996045@nixpkgs.nixlore.dev>
In-Reply-To: <9043@nixpkgs.nixlore.dev>
References: <9043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9043#issuecomment-125996045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that the mirrors are both good, but the tarball changes location because they keep the newest one on a different path than the others (add `OLD/`). Now we try both locations.
