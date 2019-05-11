From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 11 May 2019 06:48:27 +0000
Message-ID: <60788.c491485294@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491485294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say I would appreciate the option to set the data storage path as well. Similar to @kampa I have a seperate data disk that is not mounted at /var/lib where I want the data to be stored. My solutions for now were symlinks or bind-mounts, and it mostly worked fine, but where a dataDir option is provided I prefer to use that.

Because there is no really clean way to do that here, I will leave it like it is for now, unless the discussion comes to a different conclusion.
