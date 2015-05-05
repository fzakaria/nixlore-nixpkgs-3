From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gids not consistent between stable and unstable.
Date: Tue, 05 May 2015 08:19:47 +0000
Message-ID: <7700.c98990876@nixpkgs.nixlore.dev>
In-Reply-To: <7700@nixpkgs.nixlore.dev>
References: <7700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7700#issuecomment-98990876
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll repeat my previous comment on this.

There isn't a formed consensus on these things. I personally don't care that the integer value for the group doesn't match up with the uid value. I care that the default username and groupname match the servicename and that there is a default. The important thing is that the value isn't just changed on rut. If you decide to change a uid/gid value then you need to migrate previous installations using something like an activation chown/chmod checker. 

Also mistakes are a thing.
