From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: create intermediate home directories as 0755
Date: Fri, 05 Jun 2020 06:20:42 +0000
Message-ID: <50857.c639283087@nixpkgs.nixlore.dev>
In-Reply-To: <50857@nixpkgs.nixlore.dev>
References: <50857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50857#issuecomment-639283087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though this might not be the best solution, it's _a_ solution, and I think this is better to merge this than continue leaving it broken.
> 
> Unless somebody brings up a good reason this shouldn't be done I'll merge this soon

See my concern above: https://github.com/NixOS/nixpkgs/pull/50857#issuecomment-440728087

It's easier for someone, who uses weird home directories to also take care of fixing the ownership with tmpfiles rules rather than working around our assumptions that we do when creating the user's home directory.
