From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 44 (master)
Date: Fri, 10 Aug 2018 08:22:02 +0000
Message-ID: <42882.c412012646@nixpkgs.nixlore.dev>
In-Reply-To: <42882@nixpkgs.nixlore.dev>
References: <42882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42882#issuecomment-412012646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtiff`: we use patch-set from Debian, and as of #44815 it contains file named after all CVEs here except for `CVE-2018-10126`.  Hmm, this lazy way of patching is a bit unfriendly to vulnix, as it's not apparent which versions fix which CVEs :-/
