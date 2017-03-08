From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 57.1 -> 58.2
Date: Wed, 08 Mar 2017 14:34:22 +0000
Message-ID: <23635.c285056541@nixpkgs.nixlore.dev>
In-Reply-To: <23635@nixpkgs.nixlore.dev>
References: <23635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23635#issuecomment-285056541
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [ICU's TRAC #12276](https://ssl.icu-project.org/trac/ticket/12276) CVE-2015-2632, CVE-2015-4844 and CVE-2016-0494 are not present in 58.x since the vulnerable module was removed.

According to Debian's [DSA-3725](https://www.debian.org/security/2016/dsa-3725)  CVE-2016-6293 and CVE-2016-7415 was fixed in their 57.1-5 package.
The corresponding TRAC tickets are not public so can't be sure it was fixed upstream in 58.x
