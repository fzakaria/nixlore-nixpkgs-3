From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-ng: hoogleLocal support
Date: Sat, 18 Apr 2015 17:49:03 +0000
Message-ID: <5908.c94187098@nixpkgs.nixlore.dev>
In-Reply-To: <5908@nixpkgs.nixlore.dev>
References: <5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5908#issuecomment-94187098
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This recipe works for me.  It seems like it would be more user-friendly if withHoogle was included and documented in the standard system, or, even better, if the presence of hoogle in a ghcWithPackages expression could cause it to be invoked automatically.
