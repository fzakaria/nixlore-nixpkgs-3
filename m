From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.6 -> 4.0.8 (fixes CVE-2017-15120)
Date: Sun, 28 Jan 2018 17:22:03 +0000
Message-ID: <32565.c361079368@nixpkgs.nixlore.dev>
In-Reply-To: <32565@nixpkgs.nixlore.dev>
References: <32565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32565#issuecomment-361079368
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj: the current version in nixpkgs ~[is insecure](https://doc.powerdns.com/recursor/security-advisories/powerdns-advisory-2018-01.html)~ (I incidentally helped to discover that CVE), so I suppose "we" should start by trying the updated version.  DNSSEC records in news.ycombinator.com [seem OK ATM](http://dnsviz.net/d/news.ycombinator.com/dnssec/), so if the new version suffers from this as well, we should move the issue upstream.
