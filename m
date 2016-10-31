From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 14:52:27 +0000
Message-ID: <20012.c257314991@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257314991
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why the remote machine should ever evaluate any Nix expressions when all store paths it needs are provided from the outside, i.e. the machine running Nixops. The behavior you've described makes no sense to me. Which is why I cannot say anything about it without some investigation. I cannot investigate, however, because I cannot easily duplicate your setup. Therefore, I cannot help you with this issue.
