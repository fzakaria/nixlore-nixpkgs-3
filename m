From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal 1.7.411 -> 1.16.0
Date: Wed, 10 Jun 2015 08:28:46 +0000
Message-ID: <7924.c110649762@nixpkgs.nixlore.dev>
In-Reply-To: <7924@nixpkgs.nixlore.dev>
References: <7924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7924#issuecomment-110649762
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what exactly happened, but now we have two openal expressions that became the same (see https://github.com/NixOS/nixpkgs/pull/6487). The `openal`, I guess, was supposed to be one from CreativeLabs, and `openal-soft` is a forked version.
I'm not sure exactly how to proceed, but we don't need two nearly identical openal exprs, for sure.
