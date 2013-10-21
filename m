From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Grub Development Version / Update Grub Configuration Module
Date: Mon, 21 Oct 2013 08:52:01 +0000
Message-ID: <1101.c26701116@nixpkgs.nixlore.dev>
In-Reply-To: <1101@nixpkgs.nixlore.dev>
References: <1101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1101#issuecomment-26701116
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer not to have multiple versions of GRUB 2, or ad hoc options like boot.loader.grub.dev. If this version is stable enough for Arch/Gentoo, maybe we should just use it as the default?
