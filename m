From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 31 Oct 2019 16:05:17 +0000
Message-ID: <72057.c548448307@nixpkgs.nixlore.dev>
In-Reply-To: <72057@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#issuecomment-548448307
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if the base branch has the required commits for this to pass CI, but it's a LGTM.

I think it should have, it built fine for me locally.

I'll have a look if I can do something short term that makes ofborg successfully build `pkgsMusl` stuff -- that doesn't always seem to work.
