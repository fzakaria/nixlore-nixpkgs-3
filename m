From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rename mutableUsers to onlyDeclarative
Date: Sat, 30 Jul 2016 10:37:16 +0000
Message-ID: <17210.c236358244@nixpkgs.nixlore.dev>
In-Reply-To: <17210@nixpkgs.nixlore.dev>
References: <17210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17210#issuecomment-236358244
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :-1:  on this, I don't think the old option is confusing at all, so to me this is just a nuisance waiting to happen.

Anyway, I think instead of renaming, you should at least add a `mkRemovedOptionModule` for `mutableUsers`. I don't see a good way of communicating what the correct uprade is.
