From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: add a debug-output to a few packages
Date: Fri, 13 Mar 2020 18:42:23 +0000
Message-ID: <80751.c598862452@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751#issuecomment-598862452
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. It's one thing to provide debug symbols for some widely used libraries (e.g. Qt), but who really needs debug symbols for `htop`?
