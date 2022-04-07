From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 07 Apr 2022 17:59:11 +0000
Message-ID: <43795.c1092038404@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1092038404
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann @rnhmjoj I received a question today whether it would make sense to move all `.a` files in nixpkgs to `.static` outputs.

It sounds good to me, but would there be any problems with having to list `.static` outputs explicitly in dependencies, or with automatic finding of e.g. `pkg-config` dependencies in package sets such as `pkgsStatic`?
