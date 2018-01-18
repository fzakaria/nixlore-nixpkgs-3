From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of linuxPackages.perf
Date: Thu, 18 Jan 2018 17:33:56 +0000
Message-ID: <34017.r89868661@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017#pullrequestreview-89868661
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc #33813 @lopsided98 @bgamari

This looks OK, but maybe `else "CROSS_COMPILE` was meant to be replaced by `else makeFlags`.
