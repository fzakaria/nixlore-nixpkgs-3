From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc (8.0.2) has lots of missing packages.
Date: Tue, 07 Nov 2017 07:32:29 +0000
Message-ID: <31306.c342398859@nixpkgs.nixlore.dev>
In-Reply-To: <31306@nixpkgs.nixlore.dev>
References: <31306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31306#issuecomment-342398859
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering Don't you have any problem running this command?

    $ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p ghc --run 'ghc-pkg check'

Also I wonder when will `ghc821` be adapted as the default `nixos.ghc`?
