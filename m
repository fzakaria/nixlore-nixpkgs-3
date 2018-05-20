From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: 2017 -> 2018, document update process
Date: Sun, 20 May 2018 17:59:51 +0000
Message-ID: <40232.c390499766@nixpkgs.nixlore.dev>
In-Reply-To: <40232@nixpkgs.nixlore.dev>
References: <40232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40232#issuecomment-390499766
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like whoever does this may have to spend some time updating the inter-dependencies between the various `bin.nix` packages to get them to build.  I gave it a shot and it doesn't appear trivial, plus there's the whole `pkgs.nix` CTAN distribution to consider.
