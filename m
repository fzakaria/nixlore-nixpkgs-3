From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 23 Jan 2016 08:59:33 +0000
Message-ID: <7701.c174162890@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174162890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ATM qt5 is broken (even at evaluation time) and I've got WIP to fixup the problem with `pkg.dev.out.dev.lib`. Hydra has just started building with recent updates to this branch http://hydra.nixos.org/jobset/nixos/closure-size
