From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hotfixes for nixos-unstable
Date: Sat, 27 Jun 2015 23:29:37 +0000
Message-ID: <8480.c116165545@nixpkgs.nixlore.dev>
In-Reply-To: <8480@nixpkgs.nixlore.dev>
References: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480#issuecomment-116165545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The structure of channels comes from our pre-git days, but it contains git short hash now. And you _can_ do a nixos-rebuild switch with that scheme, as that command also supports nixpkgs from an URL.
