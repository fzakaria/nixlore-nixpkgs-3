From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option to disable the initrd
Date: Mon, 23 Feb 2015 10:58:23 +0000
Message-ID: <6520.c75522824@nixpkgs.nixlore.dev>
In-Reply-To: <6520@nixpkgs.nixlore.dev>
References: <6520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6520#issuecomment-75522824
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently initrd generation is already disabled for containers (see `system/boot/stage-1.nix`). This could be turned into an explicit option.
