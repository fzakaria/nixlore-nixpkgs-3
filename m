From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Wed, 02 Apr 2014 15:22:33 +0000
Message-ID: <2097.c39343695@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39343695
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i misunderstood the impact.
On Apr 2, 2014 4:00 PM, "Eelco Dolstra" notifications@github.com wrote:

> Hm, I was kind of wondering already what the impact of that rename would
> be. So we should either automatically create the postgres user if it
> doesn't exist, or we should revert the rename. (Was there actually any real
> issue with having a "root" user?)
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39333147
> .
