From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing haskellPackages.yst fails
Date: Sat, 23 Sep 2017 07:38:17 +0000
Message-ID: <29552.c331617543@nixpkgs.nixlore.dev>
In-Reply-To: <29552@nixpkgs.nixlore.dev>
References: <29552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29552#issuecomment-331617543
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version probably isn't in nixpkgs yet. I was able to make yst 0.5.1.1 build by adding a "jail break" to `haskell-packages/configuration-common.nix`. If you don't have nixpkgs checked out you could do the override another way.
