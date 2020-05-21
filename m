From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Thu, 21 May 2020 07:30:18 +0000
Message-ID: <88384.c631932634@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-631932634
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some distributions that still guarantee support of Python 2 for a few years (say, RHEL), so if someone from our community is sufficiently motivated, it shouldn't be too hard to piggyback on their fixes.  _In any case, we should try to migrate everything away from it, but I suspect in some cases it will still be very hard._
