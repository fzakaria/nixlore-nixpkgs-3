From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.threepennyGui: Fix by requiring aeson-0.6.2.1
Date: Thu, 01 May 2014 15:15:48 +0000
Message-ID: <2459.c41919154@nixpkgs.nixlore.dev>
In-Reply-To: <2459@nixpkgs.nixlore.dev>
References: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459#issuecomment-41919154
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might consider applying https://github.com/fpco/stackage/blob/master/patching/patches/threepenny-gui-0.4.1.0.patch to fix the build error instead of bringing back the old version of aeson.
