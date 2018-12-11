From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] rust-cbindgen: 0.6.2 -> 0.6.7
Date: Tue, 11 Dec 2018 08:12:34 +0000
Message-ID: <51805.c446109903@nixpkgs.nixlore.dev>
In-Reply-To: <51805@nixpkgs.nixlore.dev>
References: <51805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51805#issuecomment-446109903
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl
> Maybe make a separate attribute `rust-cbindgen_0_6_7` to be used only in firefox?

There is only one consumer of that package and that is firefox. Do you still think it would be a benefit to someone to keep the old version around?

At the time of the original commit I checked the changelog and it did break a bit of older configurations. If there are users outside of nixpkgs those would benefit from it.

While I usually am all for stability on a stable branch I am not sure of the additional value. Most people would probably have it in their local Cargo.toml anyway?!?

I am not set on an opinon. Happy to add another attribute if you really think it is required.
