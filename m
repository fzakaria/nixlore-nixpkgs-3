From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock: Make sure that man pages get installed
Date: Wed, 28 Jan 2015 18:29:30 +0000
Message-ID: <6014.c71888242@nixpkgs.nixlore.dev>
In-Reply-To: <6014@nixpkgs.nixlore.dev>
References: <6014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6014#issuecomment-71888242
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/man` is automatically moved to `$out/share/man`, but it's cleaner to use `$out/share/man` in the first place.
