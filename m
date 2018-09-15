From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flink: 1.5 -> 1.6
Date: Sat, 15 Sep 2018 00:00:42 +0000
Message-ID: <46659.c421513488@nixpkgs.nixlore.dev>
In-Reply-To: <46659@nixpkgs.nixlore.dev>
References: <46659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46659#issuecomment-421513488
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we need to keep 4 versions of this in nixpkgs? 
According to upstream https://flink.apache.org/downloads.html#update-policy-for-old-releases :

> As of March 2017, the Flink community decided to support the current and previous minor release with bugfixes. If 1.2.x is the current release, 1.1.y is the previous minor supported release. Both versions will receive bugfixes for critical issues.

So IMO we should keep 1.5.3 and 1.6.0, and drop the older versions.
