From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.10 -> 1.47.11
Date: Mon, 19 Aug 2019 12:53:34 +0000
Message-ID: <66911.c522559947@nixpkgs.nixlore.dev>
In-Reply-To: <66911@nixpkgs.nixlore.dev>
References: <66911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66911#issuecomment-522559947
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the changelog :
```
help2man (1.47.11) unstable; urgency=medium

  * Adjust maintainer sanity check again, this time to handle binary NMUs
    (closes: #934601).

 -- […] <[…]>  Mon, 12 Aug 2019 22:52:07 +1000
```
The new version seems to be for a debian related issue (https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=934601). It should be safe to merge in `staging`.

I am building it for tests at the moment.
