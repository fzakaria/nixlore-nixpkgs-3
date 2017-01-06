From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf: missing manpage
Date: Fri, 06 Jan 2017 10:26:39 +0000
Message-ID: <21706.c270875219@nixpkgs.nixlore.dev>
In-Reply-To: <21706@nixpkgs.nixlore.dev>
References: <21706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21706#issuecomment-270875219
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I build fzf again once I've built it before? Just to see the build happening again?

With `nix-build ~/code/nixpkgs/pkgs/top-level/all-packages.nix -A fzf` I get `error: cannot auto-call a function that has an argument without a default value (‘system’)`. What can I do to fix this?
