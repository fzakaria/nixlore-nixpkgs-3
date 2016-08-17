From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: handle -nostdinc{++,}
Date: Wed, 17 Aug 2016 16:32:11 +0000
Message-ID: <17794.c240468896@nixpkgs.nixlore.dev>
In-Reply-To: <17794@nixpkgs.nixlore.dev>
References: <17794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17794#issuecomment-240468896
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested that this works well on a slightly upgraded Darwin stdenv (and built `vim` and `git` with it), but not on the mainline one. It should otherwise be almost identical to the usual Darwin stdenv so I don't expect this to break Darwin.

It seems pretty safe to merge to me, since @abbradar has tested on NixOS.
