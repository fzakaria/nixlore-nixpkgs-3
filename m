From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Tue, 15 Oct 2019 01:23:21 +0000
Message-ID: <68353.c541994707@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-541994707
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `types.coercedTo` should work.

Thanks @Infinisil, that looks better.

I'm still hoping to hear more opinions about whether this sort of change is something we actually **want** in nixos. Clearly @Scriptkiddi wants this change, as they opened this PR. I think I'm in favor of this change. Is anyone against these types of changes to nixos?

This might be a good time to ping @danbst, @aszlig, and @thoughtpolice as the idea is that these changes would make their way into the `postgresql` module as well. What do you think about this type of functionality in nixos? See the [implementation](https://github.com/NixOS/nixpkgs/compare/master...aanderse:sql?expand=1) and then an [example](https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-530636986) for usage, but the basic idea is deeper database and database user provisioning than already exists in nixos.
