From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Tue, 23 Feb 2016 08:58:56 +0000
Message-ID: <2427.c187607328@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-187607328
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

misread your comment and wound up with another idea, an argument similar to ssh -A, so nix-build will proxy the ssh-agent stuff from the build user to the user running nix-build, that would solve the current ssh-agent issues
