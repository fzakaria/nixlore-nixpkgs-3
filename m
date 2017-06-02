From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify distinction between the two seemingly unrelated sets of node packages
Date: Fri, 02 Jun 2017 14:41:03 +0000
Message-ID: <23259.c305807911@nixpkgs.nixlore.dev>
In-Reply-To: <23259@nixpkgs.nixlore.dev>
References: <23259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23259#issuecomment-305807911
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using node2nix and found myself needing to override the configure scripts inside nodegit package, I posted an issue on node2nix issues https://github.com/svanderburg/node2nix/issues/50#issuecomment-305799513

I had previously looked at npm2nix, but it seems abandoned, with the last commit being a year ago? Also not much docs on how to use it.

Many other language infrastructures in Nix seem to have a nix specified toolchain, like buildStackProject for haskell. But it seems that there's no consensus on this for nodejs ecosystem in NixOS. Sometimes you can get packages from pkgs.nodePackages but other times you need to use node2nix within your own nix shell, I still haven't figured out how to integrate all these methods.
