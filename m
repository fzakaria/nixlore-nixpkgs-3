From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 11:48:29 +0000
Message-ID: <14670.c209896472@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209896472
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I've not thought of this. I like adding `qmakeHook` (analogous to `autoreconfHook`) derivation more than `qmakeConfigurePhase` string attribute -- what do you think?
