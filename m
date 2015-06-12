From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-ng: hoogleLocal support
Date: Fri, 12 Jun 2015 00:27:38 +0000
Message-ID: <5908.c111313983@nixpkgs.nixlore.dev>
In-Reply-To: <5908@nixpkgs.nixlore.dev>
References: <5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5908#issuecomment-111313983
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've rebased this PR onto the latest master, and made `withHoogle` a combinator.

To do so, I had to expose the haskell packages as `haskellPackages` on the environment created by `ghcWithPackages`; does that seem like a decent name?

Would you suggest any other changes, or does this look good?
