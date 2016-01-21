From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add nginxModules.brotli
Date: Thu, 21 Jan 2016 20:49:52 +0000
Message-ID: <12525.c173703693@nixpkgs.nixlore.dev>
In-Reply-To: <12525@nixpkgs.nixlore.dev>
References: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525#issuecomment-173703693
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the repo and homepage exist fine at https://github.com/bagder/libbrotli
Actually I was writing the nix brotli exactly the same time you pushed yours (I finished 30 min after your push). I would also say, that brotliUnstable is useless, should we just raise the version of brotli from v0.3 to head? Brotli isn't finalized, so there's actually no point in having a "stable" version.
