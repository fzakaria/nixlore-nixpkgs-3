From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Sat, 09 Feb 2019 12:10:43 +0000
Message-ID: <55071.c462039282@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-462039282
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I think there is a bug here.

Yeah, I'd double check that `type git` actually points to `~/.nix-profile/bin/git` (should've thought of that before), but if it does then this sure looks like a bug.
