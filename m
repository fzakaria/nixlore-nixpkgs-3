From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 20 Mar 2016 13:06:29 +0000
Message-ID: <13890.c198927410@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-198927410
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess based on this argumentation we should probably revert the module system, because it makes things way too easy for people who have no idea how the guts of Nix are made.

My point was not that we shouldn't make things easier. My point is that we don't now have users who are uncomfortable with editing text files, and no single change you make will change that, so unless this work makes things easier for the users _we actually have_, arguments about accessibility mean less. But I can't evaluate whether your proposal does or doesn't make things easier, or at what cost, because I don't know what it is.
