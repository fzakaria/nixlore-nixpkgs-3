From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Fri, 17 Oct 2014 08:33:08 +0000
Message-ID: <2689.c59483130@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59483130
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still broken for me. This issue is literally driving people away from using nix for OS X haskell development. I keep suggesting that people use nix then they run into this problem and have to spend ages rebuilding or copying over files. Eventually they just give up and do what they were doing before. 

This issue also seems to be causing a number of haskell packages to fail for darwin on hydra: 

http://hydra.nixos.org/build/15877320/
http://hydra.nixos.org/build/15877320/nixlog/1
