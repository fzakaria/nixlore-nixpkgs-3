From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Tue, 31 Oct 2017 21:27:17 +0000
Message-ID: <29250.c340912181@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-340912181
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michalrus PR backlog only grows with time. Less people with commit access → more load. Nobody would expect people under load to be more precise. 

As for help of a machine — well, nobody so far has managed to convince people to move to a VCS that actually cares about integrity. At least all the branches anyone cares about long-term are force-push protected, or so I hope (but I only care about `master` and `staging`, so it is true for me).

I have no idea why people like to do PRs from branches inside `NixOS/Nixpkgs`, either. Member pushes can be allowed with one click for PR branches in forks anyway. One of the few things GitHub actually seems able to do w.r.t. permissions…
