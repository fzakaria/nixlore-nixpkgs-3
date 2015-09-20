From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix build on kernel >= 4.2
Date: Sun, 20 Sep 2015 04:55:18 +0000
Message-ID: <9953.c141748486@nixpkgs.nixlore.dev>
In-Reply-To: <9953@nixpkgs.nixlore.dev>
References: <9953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9953#issuecomment-141748486
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `linux-recent.patch` is already used here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/broadcom-sta/default.nix#L21

In this PR, I'm just updating the existing patch to work with kernel 4.2.
