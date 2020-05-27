From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.thinc: 7.4.0 -> 7.4.1
Date: Wed, 27 May 2020 06:48:37 +0000
Message-ID: <89004.r418900316@nixpkgs.nixlore.dev>
In-Reply-To: <89004@nixpkgs.nixlore.dev>
References: <89004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89004#pullrequestreview-418900316
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As usual with spaCy, all packages need to be updated in concert. In this case, spaCy hard-depends on `thinc == 7.4.0`. We could relax the dependency to `7.4.*` and see if spaCy still works.
