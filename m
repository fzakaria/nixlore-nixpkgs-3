From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-dedupe: remove broken and abandoned package
Date: Tue, 10 Mar 2020 00:15:54 +0000
Message-ID: <82124.c596839115@nixpkgs.nixlore.dev>
In-Reply-To: <82124@nixpkgs.nixlore.dev>
References: <82124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82124#issuecomment-596839115
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'd say we go for no alias and no release notes, for this particular one, since it's so clear no one has used this for 1+ years.  In the unlikely event someone is disrupted, they'd need to run `git log` anyways to find a historical checkout of NixPkgs where this still built.

Let's merge this as-is.
