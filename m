From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] brave: 1.3.118 -> 1.4.95
Date: Fri, 06 Mar 2020 07:51:10 +0000
Message-ID: <81078.c595645981@nixpkgs.nixlore.dev>
In-Reply-To: <81078@nixpkgs.nixlore.dev>
References: <81078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81078#issuecomment-595645981
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
> Conflicts in git are only concerned with file contents and not commit messages

I am concerned with the jump in the diff since 0.69.128 to 1.4.95 instead of 1.3.118. There will be a conflict during the cherry pick.

> we don't merge between master/unstable and stable branches... 

OK, I think I don't know the mechanism behind how the stable branches are being updated so as to not fall behind master/unstable. I assume it is a merge operation between a sufficiently mature version of old master/unstable, not a continuous cherry-pick from master/unstable.
