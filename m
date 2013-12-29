From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 29 Dec 2013 08:24:55 +0000
Message-ID: <1407.c31313411@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31313411
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just talking about putting kippo.cfg in etc. As far as i have seen
you can edit paths there.
On Dec 29, 2013 12:55 AM, "tomberek" notifications@github.com wrote:

> @offlinehacker https://github.com/offlinehacker : the config can be
> done like that, but the weird stuff is the filesystem (fs.pickle), data,
> utils, txtcmds, etc. It ends up being a lot of files and directories that
> should be editable and not in the read-only store. That's why I decided to
> put much of it into /var/log and /var/lib, editable by the kippo user and
> group.
> 
> Or were you talking about just moving kippo.cfg to etc? That should be
> much easier.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31307764
> .
