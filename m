From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Wed, 22 Mar 2017 13:04:32 +0000
Message-ID: <22810.c288391709@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-288391709
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this on Sierra once I pass `dead_code` to linker when building `purescript`. See https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-288345915

That makes no sense to me, why is it suddenly using longer path?
