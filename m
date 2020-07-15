From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: clean up the useXFS option
Date: Wed, 15 Jul 2020 16:12:23 +0000
Message-ID: <86111.c658856821@nixpkgs.nixlore.dev>
In-Reply-To: <86111@nixpkgs.nixlore.dev>
References: <86111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86111#issuecomment-658856821
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM. However, I can't test this (I don't use X).

I did some basic testing now. It throws the expected error message when you eval with `useXFS` set, and the new `fontPath` option does work (with a local path, but it should work at least as much as it used to).
