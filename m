From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM plugin for ld.gold support
Date: Mon, 19 Aug 2013 08:25:47 +0000
Message-ID: <840.c22857276@nixpkgs.nixlore.dev>
In-Reply-To: <840@nixpkgs.nixlore.dev>
References: <840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/840#issuecomment-22857276
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra completed rebuild, and the only issue is in that binutils_gold fails on freeBSD (which I consider minor, LLVM is hardly used there) http://hydra.nixos.org/build/5730308/nixlog/1/tail-reload. All looks good.
