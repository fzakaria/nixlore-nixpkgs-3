From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Mon, 19 Dec 2016 12:08:55 +0000
Message-ID: <21145.c267949418@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-267949418
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `parted` looks like that, and [`coreutils`](https://github.com/NixOS/nix/pull/1131#issuecomment-267809296), too, which blocks almost all Linux stuff.
