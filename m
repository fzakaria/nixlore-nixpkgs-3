From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: py: Could not find a version that satisfies the requirement pluggy
Date: Wed, 06 Nov 2019 12:20:22 +0000
Message-ID: <60684.c550285067@nixpkgs.nixlore.dev>
In-Reply-To: <60684@nixpkgs.nixlore.dev>
References: <60684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60684#issuecomment-550285067
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but that isn't really practical on a large scale.
Sometimes you have tens of dependencies which all don't exactly match the versions in nixpkgs.
If there isn't already, we should have something like what `doJailbreak` does for Haskell packages. (Strip dependency version requirements).
