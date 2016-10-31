From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 20:38:41 +0000
Message-ID: <20012.c257413683@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257413683
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing a terrible job communicating. I don't think there's a bug anywhere. I really just think we should make all-cabal-hashes deterministic (like nix expressions ought to be) and this is one reason why: deployment from macOS. Please forgive me if I'm distracting the point with all the other tangential detail.
