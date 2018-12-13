From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Allow the use to pass extraBuildMk to append to mk/build.mk
Date: Thu, 13 Dec 2018 16:49:43 +0000
Message-ID: <51927.c447039879@nixpkgs.nixlore.dev>
In-Reply-To: <51927@nixpkgs.nixlore.dev>
References: <51927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51927#issuecomment-447039879
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There appears to be no sane way currently to add custom stuff to `mk/build.mk`.

You can append code to `preConfigure` that modifies that file, i.e. by means of  `overrideDerivation`. There might be other ways, too, I haven't thought about this much.
