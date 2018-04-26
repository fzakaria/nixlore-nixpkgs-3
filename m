From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 16:06:12 +0000
Message-ID: <39515.c384697409@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384697409
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that's partly by design. IMO very few people outside of maintainers are even going to know that foo-light exists.

How so? `nix-env -qa` and https://nixos.org/nixos/packages.html finds the variants just fine.

> I guess in my thinking behind this you should always assume that foo is the light version of the package.

No, the defaults should be what users expect. It would be insane to have a say, Firefox without audio support or video decoding support by default in 2018.

>  Some overrides are arguably okay to leave in all-packages.nix but there so many are ugly names that it gets very inconsistent.

Yes I do agree the naming should be made consistent.
