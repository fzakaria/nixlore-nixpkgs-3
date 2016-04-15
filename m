From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document updating the packages in TeXLive
Date: Fri, 15 Apr 2016 13:25:24 +0000
Message-ID: <13736.c210463236@nixpkgs.nixlore.dev>
In-Reply-To: <13736@nixpkgs.nixlore.dev>
References: <13736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13736#issuecomment-210463236
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It looks like `tug.ctan.org` (re: update instructions) doesn't work for ftp, but `tug.org` does
2. It looks like most of the hashes have recently changed, and regenerating the same release-2015 pkgs.nix gives new hashes and sometimes even new versions (hashes for old versions have also changed)

The modification date on `texlive.tlpdb` online is `05 April 2016`

Does anyone have any idea what is going on?

@vcunat should I just regenerate everything?
