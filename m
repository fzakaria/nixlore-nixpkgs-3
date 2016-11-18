From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Fri, 18 Nov 2016 20:04:28 +0000
Message-ID: <20494.c261628567@nixpkgs.nixlore.dev>
In-Reply-To: <20494@nixpkgs.nixlore.dev>
References: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494#issuecomment-261628567
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't then the real fix to fix cairo, or panda to be pure? Or am I missing something? This might be indicative to the hole linking of external libraries in cabal is broken for Mac OS ?
