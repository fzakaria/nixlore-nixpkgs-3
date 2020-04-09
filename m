From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 09 Apr 2020 06:45:31 +0000
Message-ID: <78810.c611359768@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-611359768
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made a daily systemd timer to prune old medias: [...]
> By default it delete medias from remote server older than 7 days (maybe add an option to configure this ?)

I would love to see this in this PR (not sure about others though). I would recommend making this configurable. Not only the time period, but other things as well (don't know whether there are flags for `tootctl` maybe to limit the prune to run for 30 mins or something like that...).
