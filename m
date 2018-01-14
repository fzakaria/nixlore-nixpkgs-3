From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilty Roundup 32
Date: Sun, 14 Jan 2018 08:28:00 +0000
Message-ID: <33826.c357496236@nixpkgs.nixlore.dev>
In-Reply-To: <33826@nixpkgs.nixlore.dev>
References: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826#issuecomment-357496236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's better to scan `release-17.09` (in future) &ndash; I would think it's more security-centered and likely to contain more unfixed CVEs than unstable/master.  (Though there certainly *can* be issues not present in 17.09 and present in unstable/master; maybe best scan _both_ at once.)
