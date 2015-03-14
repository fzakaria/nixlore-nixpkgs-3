From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libarchive (cpio) directory traversal vulnerability
Date: Sat, 14 Mar 2015 11:25:31 +0000
Message-ID: <6799.c80354969@nixpkgs.nixlore.dev>
In-Reply-To: <6799@nixpkgs.nixlore.dev>
References: <6799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6799#issuecomment-80354969
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is just a workaround instead of fixing the "vulnerability" in cpio itself, but we've done that already, I believe. Commit f3bf4505a91 is contained in our master, CVE: https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2015-1197.

I've not gone into any detailed inspection, though.
