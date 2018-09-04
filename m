From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 17:26:08 +0000
Message-ID: <46047.c418451438@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418451438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream claims there are no incompatible changes
- https://www.ghostscript.com/doc/9.23/News.htm
- https://www.ghostscript.com/doc/9.24/News.htm

so I guess we'll chance it.  I see [ABI changes](https://abi-laboratory.pro/index.php?view=timeline&l=ghostscript) but perhaps those were considered internal symbols or something.  EDIT: I also rebuilt several dependants successfully.
