From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: shared libs must be enabled for new ghcs
Date: Sat, 03 Oct 2015 10:32:11 +0000
Message-ID: <10170.c145235699@nixpkgs.nixlore.dev>
In-Reply-To: <10170@nixpkgs.nixlore.dev>
References: <10170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10170#issuecomment-145235699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would be a nice solution, IMHO. Many Cabal files don't declare
those extensions, unfortunately, but some do, and that approach would
work fine for those.
