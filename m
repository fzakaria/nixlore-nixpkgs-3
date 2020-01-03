From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Fri, 03 Jan 2020 14:03:01 +0000
Message-ID: <6244.c570580233@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-570580233
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess it happens when nix/store/... is mutated outside of nix. vscode extensions are good candidates to replicate this error I think.
> 
> You're not supposed to ever do this.

I did'nt do it directly I guess it was done by another process.
