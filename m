From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 14:38:39 +0000
Message-ID: <20012.c257310916@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257310916
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we agree that `callHackage` will depend on a new version of all-cabal-hashes non-deterministically? That is fundamentally the problem.
