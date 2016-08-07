From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-doc: add patches to coding conventions
Date: Sun, 07 Aug 2016 19:22:04 +0000
Message-ID: <17549.c238102603@nixpkgs.nixlore.dev>
In-Reply-To: <17549@nixpkgs.nixlore.dev>
References: <17549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17549#issuecomment-238102603
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it should be mentioned that the purpose of `fetchpatch` is auto-generated patches that tend to change hash over time. For other cases, direct `fetchurl` is probably a better choice, though almost all patches seem generated nowadays...
