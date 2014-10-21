From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 17:43:37 +0000
Message-ID: <2689.c59967349@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59967349
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still broken for me. This issue is literally driving people away from using nix for OS X haskell development. I keep suggesting that people use nix then they run into this problem and have to spend ages rebuilding or copying over files. Eventually they just give up and do what they were doing before.

Yeah I decided to give Nix a go yesterday and I this was the first thing I ran into, couldn't get it working. Think I'll stick with cabal sandboxes for now.
