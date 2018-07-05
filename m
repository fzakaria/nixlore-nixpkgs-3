From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Thu, 05 Jul 2018 14:55:58 +0000
Message-ID: <42781.c402750358@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-402750358
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could have sworn there was a builtin or library function that already does that, but I couldn’t find anything.

I built a pure nix function to do that in the past but it wouldn't work in that case as it depends on the derivation output to calculate the hash.
