From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 10 May 2019 21:38:35 +0000
Message-ID: <60788.c491437813@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491437813
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please make sure the state directory is configurable?
> It would help immensely for keeping control over user generated content, such as avatars, media, etc. which needs to be backed up regularly.
> A typical name for this option in nix services is `dataDir` which could easily default to `/var/lib/mastodon`.
> 
> Thanks for your effort. +1

@kampka can you please elaborate on what backup and control needs you have that won't work with `/var/lib/mastadon`?
