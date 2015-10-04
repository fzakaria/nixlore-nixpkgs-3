From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary caches for Haskell packages with profiling enabled?
Date: Sun, 04 Oct 2015 18:10:28 +0000
Message-ID: <10143.c145370376@nixpkgs.nixlore.dev>
In-Reply-To: <10143@nixpkgs.nixlore.dev>
References: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143#issuecomment-145370376
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti could we perhaps use multi-output derivations to separate the profiled libraries from the regular libraries?
