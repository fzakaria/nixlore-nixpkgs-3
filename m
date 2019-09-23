From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/fuse permissions are too restrictive
Date: Mon, 23 Sep 2019 08:37:02 +0000
Message-ID: <68792.c534007427@nixpkgs.nixlore.dev>
In-Reply-To: <68792@nixpkgs.nixlore.dev>
References: <68792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68792#issuecomment-534007427
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, on my 19.09 system `/dev/fuse` does have 666 permission, despite `/run/tmpfiles.d/static-nodes.conf` containing a line `c! /dev/fuse 0600 - - - 10:229`.
