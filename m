From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Thu, 03 Nov 2016 01:48:47 +0000
Message-ID: <20072.c258048899@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-258048899
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean you'd have to use it in the same way as `nix-prefetch-git`, i.e. outside of a derivation to update a nix expression. One goal of nixpkgs is to have a given checkout be completely deterministic. E.g. you can go back to nixpkgs as it was when @edolstra wrote his thesis and build firefox there, I believe.
