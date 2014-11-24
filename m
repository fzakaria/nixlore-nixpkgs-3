From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 01:05:26 +0000
Message-ID: <5099.c64143503@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64143503
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given specifics of this issue, maybe we can just add "buildCoreLibraries" argument to `haskell-packages` and use `if buildCoreLibraries then callPackage ... else null` everywhere?
