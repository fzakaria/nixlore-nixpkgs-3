From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popfile: init at 1.1.3
Date: Sat, 23 Jan 2016 22:06:58 +0000
Message-ID: <12436.c174226028@nixpkgs.nixlore.dev>
In-Reply-To: <12436@nixpkgs.nixlore.dev>
References: <12436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12436#issuecomment-174226028
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most recent changes incorporate the comments from @nckx.
Notably:
- `POPFILE_ROOT` is set to the appropriate `/nix/store/...` install directory
- `POPFILE_USER` defaults to `$HOME/.popfile` (which is created with `0700` mode if nonexistent), though the user can specify their own `POPFILE_USER` in say `.bashrc` if desired.

I can squash these changes if you like.

As an aside, I've been running popfile for the last week quite happily.
Hopefully other Nixusians (Nixers? Nixophiles? if thats the correct term) find it useful :)
