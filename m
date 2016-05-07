From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 16:38:09 +0000
Message-ID: <15290.c217650068@nixpkgs.nixlore.dev>
In-Reply-To: <15290@nixpkgs.nixlore.dev>
References: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290#issuecomment-217650068
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that the pkgconfig file for freerdp is now called `freerdp2` which may what causes the problem here; notice that it says that can't find the package at all, not that the version is incompatible.

Anyway, perhaps weston should build against the "stable" version instead, but if so that needs to be bumped first, upstream says the recent `1.1` pre-release contains fixes for a few CVEs, which suggests that the version we're shipping is vulnerable ... but that's a different issue, I suppose.
