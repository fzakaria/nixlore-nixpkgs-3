From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mass unmark non-broken packages
Date: Thu, 02 Apr 2020 08:20:35 +0000
Message-ID: <84039.c607695722@nixpkgs.nixlore.dev>
In-Reply-To: <84039@nixpkgs.nixlore.dev>
References: <84039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84039#issuecomment-607695722
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a script somewhere that  you used to do this?

Not really.  It was pretty ad-hoc and involved building every haskell
package one at a time in a loop over several days, so I wouldn't
recommend what I did as a general approach.
