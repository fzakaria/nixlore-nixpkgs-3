From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Fri, 04 Oct 2019 06:55:16 +0000
Message-ID: <70150.c538268599@nixpkgs.nixlore.dev>
In-Reply-To: <70150@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#issuecomment-538268599
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've confirmed that this builds correctly on MacOSX.  It should be ready to be merged in.

For future reference, do you want PRs like this that change `configuration-nix.nix` to be based on the `haskell-updates` branch?  I was thinking it wouldn't be necessary, because it won't affect the `hackage2nix` process.  This PR is purely just fixing the build on MacOSX.
