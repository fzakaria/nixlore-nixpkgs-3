From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Adds patch for fixing wifi on raspberry pi
Date: Thu, 10 Jan 2019 10:10:14 +0000
Message-ID: <53694.c453041280@nixpkgs.nixlore.dev>
In-Reply-To: <53694@nixpkgs.nixlore.dev>
References: <53694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53694#issuecomment-453041280
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be backported to `linux_4_19` on stable (18.09)? I think I am seeing the same issue there - the wifi chip is not visible even though the `brcmfmac` module loads without issues.

This is a recent regression, 4.19.9 is OK, 4.19.13 is not.
