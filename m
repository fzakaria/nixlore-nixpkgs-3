From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Thu, 19 Dec 2019 09:19:15 +0000
Message-ID: <75931.r334497440@nixpkgs.nixlore.dev>
In-Reply-To: <75931@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#pullrequestreview-334497440
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@ijaketak Thanks a lot for trying to fix up `spago` here.

If you take care of the above problems, we can merge this in.

Alternatively, it may just be a lot easier to create a `dhall_1_27_0` derivation and setup `spago` so it uses it.  See https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-567037955 where I describe how to do this.
