From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Tue, 11 Jul 2017 13:21:04 +0000
Message-ID: <24683.c314441292@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-314441292
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddhanathan: there's **no** working source or mirror in nixpkgs ATM ;-)

EDIT: BTW, I believe nix(pkgs) has always been retrying if the mirror behaves reasonably, e.g. not returning some junk instead of error.
