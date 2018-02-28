From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Wed, 28 Feb 2018 13:02:24 +0000
Message-ID: <35247.c369232416@nixpkgs.nixlore.dev>
In-Reply-To: <35247@nixpkgs.nixlore.dev>
References: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247#issuecomment-369232416
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke stdenv on aarch64. https://hydra.nixos.org/build/70246649
