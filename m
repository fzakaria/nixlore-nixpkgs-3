From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hledger-web cannot be installed
Date: Wed, 02 Nov 2016 13:13:47 +0000
Message-ID: <20076.c257860255@nixpkgs.nixlore.dev>
In-Reply-To: <20076@nixpkgs.nixlore.dev>
References: <20076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20076#issuecomment-257860255
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, hledger got a new release last week (with API changes) and so most tools that depend on hledger have already upgraded.  However, hledger is in the LTS Haskell set and the versions in nixpkgs are updated on a different schedule than the other haskell packages.

The good news is, LTS Haskell 7.6 already has the new versions.  @peti can you update the LTS package set?
