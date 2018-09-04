From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build fails with Broken pipe with SSH substitutor because nix-daemon.service lacks ssh in PATH
Date: Tue, 04 Sep 2018 12:21:37 +0000
Message-ID: <46038.c418346743@nixpkgs.nixlore.dev>
In-Reply-To: <46038@nixpkgs.nixlore.dev>
References: <46038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46038#issuecomment-418346743
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if somebody could provide a justification for the `pkgs.gzip` dependency (or even better, all these dependencies), then I'd put that in comments along with a fix PR.
