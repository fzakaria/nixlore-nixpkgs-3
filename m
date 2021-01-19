From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 21:32:37 +0000
Message-ID: <71375.c763155011@nixpkgs.nixlore.dev>
In-Reply-To: <71375@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#issuecomment-763155011
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 71375` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 4 packages failed to build:
> 
>     * linuxPackages-libre.sysdig
> 
>     * oq
> 
>     * plex-media-player
> 
>     * vscode-extensions.vadimcn.vscode-lldb

It doesn't look like any of these failures are due to jq.
