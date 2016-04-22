From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monitor.nixos.org is outdated since quite some time
Date: Fri, 22 Apr 2016 11:56:46 +0000
Message-ID: <12703.c213393841@nixpkgs.nixlore.dev>
In-Reply-To: <12703@nixpkgs.nixlore.dev>
References: <12703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12703#issuecomment-213393841
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a set of algos which work 
automatically somewhat well. Doing it by 
hand ends up with update checkers 
going stale in practice. I wrote about it in 
the nix-dev ML long time ago. Probably 
the only way you can help the monitor is 
by setting meta.repositories.git and 
hoping the tags have a sane naming 
scheme.
