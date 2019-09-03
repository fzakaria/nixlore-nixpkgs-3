From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Tue, 03 Sep 2019 12:27:54 +0000
Message-ID: <62314.r282957623@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#pullrequestreview-282957623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right.  I personally think a package that builds sometimes is more useful than no package :-)  given that a bad build should not succeed in this case AFAIK.  The code seems very safe wrt. risks to other packages.

Perhaps you should clean or explain the disabled parts of `pkgs/development/compilers/ghdl/default.nix`

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
