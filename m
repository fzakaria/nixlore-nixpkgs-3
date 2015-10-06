From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Tue, 06 Oct 2015 01:04:32 +0000
Message-ID: <10215.c145713361@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145713361
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the packages can explicitly indicate, somehow, that they're supposed to be built-in?  I would definitely find it very confusing if, e.g., an override to add a patch was silently ignored.
