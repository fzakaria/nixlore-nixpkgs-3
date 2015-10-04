From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: make storage driver optional
Date: Sun, 04 Oct 2015 14:10:31 +0000
Message-ID: <10217.c145352997@nixpkgs.nixlore.dev>
In-Reply-To: <10217@nixpkgs.nixlore.dev>
References: <10217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10217#issuecomment-145352997
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why we need this option. What's wrong with Driver automaticaly
choosen by docker. It chooses Driver by priority: aufs, btrfs, zfs,
devicemapper, overlay, vfs.

V ned., 4. okt. 2015 3:58 pop. je oseba Bjørn Forsman <
notifications@github.com> napisala:

> Uhm, this makes me re-consider my first thoughts about reverting 9bfe92e
> https://github.com/NixOS/nixpkgs/commit/9bfe92ecee3359576093cfb534adbec13dcbd580
> and just focus on fixing the NixOS VM tests...
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/10217#issuecomment-145351838.
