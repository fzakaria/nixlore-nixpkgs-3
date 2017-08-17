From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline 7.0 -> 7.0.3
Date: Thu, 17 Aug 2017 18:28:25 +0000
Message-ID: <28346.c323155828@nixpkgs.nixlore.dev>
In-Reply-To: <28346@nixpkgs.nixlore.dev>
References: <28346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28346#issuecomment-323155828
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reflected the version change as requested by @danbst ; though not using the leading zero.

The general mechanism to do so was inspired by [the expression for bash](https://github.com/NixOS/nixpkgs/blob/7c58d1261609a6b660de917e9010a3d15af8c07b/pkgs/shells/bash/4.4.nix#L30)
