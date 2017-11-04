From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lame: prevent build failure from using outdated symbol list
Date: Sat, 04 Nov 2017 14:28:03 +0000
Message-ID: <31174.c341900948@nixpkgs.nixlore.dev>
In-Reply-To: <31174@nixpkgs.nixlore.dev>
References: <31174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31174#issuecomment-341900948
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel Pretty sure it worked a while back, packages with a bunch of feature flags often break on darwin. I usually change the defaults to `!stdenv.isDarwin` if the dependency doesn't fail in an obvious way.
