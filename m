From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build fails with Broken pipe with SSH substitutor because nix-daemon.service lacks ssh in PATH
Date: Tue, 04 Sep 2018 12:18:11 +0000
Message-ID: <46038.c418345689@nixpkgs.nixlore.dev>
In-Reply-To: <46038@nixpkgs.nixlore.dev>
References: <46038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46038#issuecomment-418345689
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if the `pkgs.gzip` should be made unconditional as well; I don't know if it's needed for Nix's general SSH usage, or really only for `distributedBuilds`.
