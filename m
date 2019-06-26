From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 26 Jun 2019 15:14:33 +0000
Message-ID: <63708.c505920138@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-505920138
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, [-march](https://github.com/NixOS/nixpkgs/pull/59225) is now configurable (in a pure way, of course), so you might push towards adding more such options.  I don't think it's difficult to add.  But beware, nix will force way more recompilation on you than gentoo did.  (Per-package CFLAGS/... overrides seem rather easy already.)
