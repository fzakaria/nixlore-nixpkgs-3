From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dillo: new package (and other things)
Date: Sat, 19 Apr 2014 10:12:11 +0000
Message-ID: <2303.c40865910@nixpkgs.nixlore.dev>
In-Reply-To: <2303@nixpkgs.nixlore.dev>
References: <2303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2303#issuecomment-40865910
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are unrelated.
> 
> I updated mpv according to the latest 'stable' version and pulled a request for mpv only (https://github.com/NixOS/nixpkgs/pull/2154). 
> 
> Then, I created a 'dillo' branch on my local repo, but when I tried to pull it, my mpv update wal pulled too.
> 
> Well, can you explain to me how can I do force-push? I have little skills on git.

I would start a branch that differs from master only in dillo addition
and then 
git push -f origin dillo:dillo

Be careful to force-push only to branches you don't need anymore in 
their old form, though.
