From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 25 Jan 2016 19:06:56 +0000
Message-ID: <10306.c174623712@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-174623712
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that sounds it could be a bug in `.overrideDerivation` or maybe `.override`. I also don't really know what's the difference between `fooPackage.overrideDerivation` and `lib.overrideDerivation fooPackage`. These things are relatively complex implementation-wise.
