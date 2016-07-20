From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.11.0
Date: Wed, 20 Jul 2016 16:25:28 +0000
Message-ID: <17124.c234002668@nixpkgs.nixlore.dev>
In-Reply-To: <17124@nixpkgs.nixlore.dev>
References: <17124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17124#issuecomment-234002668
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You possibly could. Do another fetchurl and in preBuild maybe or preConfigure `cp` it to where sysdig is expecting it to live.

---

Review status: all files reviewed at latest revision, 1 unresolved discussion, some commit checks broke.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17124#-:-KN86p4PoB8AUx8x2TJx:-1051218068)_
