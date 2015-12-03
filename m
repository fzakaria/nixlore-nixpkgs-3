From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add coreutils-prefixed to install coreutils as gls, ggrep, etc.
Date: Thu, 03 Dec 2015 19:36:22 +0000
Message-ID: <11421.c161756892@nixpkgs.nixlore.dev>
In-Reply-To: <11421@nixpkgs.nixlore.dev>
References: <11421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11421#issuecomment-161756892
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@burke aren't coreutils part of stdenv anyway, as as such, will replace the BSD tools anyway? or do you plan to use this in stdenv? and doesn't nixpkgs require GNU coreutils by virtue of [because of reflink](https://github.com/NixOS/nixpkgs/blob/9579c9ec7f53be31efba3803bd86661b59b0bb81/pkgs/stdenv/generic/setup.sh#L477)?
