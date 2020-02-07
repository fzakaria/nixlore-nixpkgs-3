From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Fri, 07 Feb 2020 02:14:23 +0000
Message-ID: <79115.c583202154@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583202154
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> firefox*: use version instead of ffversion

Can we not do that, please? This will make this derivation into "no way back for tor-browser and icecat, ever", unless that commit is reverted.

Some of the cleanup this does I like, but the rest, and the resulting state, IMHO, are completely insane.

Which is why, if this gets merged, then the first public branch of SLNOS will be an indefinitely maintained revert of this + #77507 (which will be impossible with this applied, so it will have to be closed).
