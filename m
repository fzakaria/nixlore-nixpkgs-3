From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Tue, 23 May 2017 08:23:40 +0000
Message-ID: <25931.c303326977@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-303326977
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think matching other databases within NixOS is a bit of a foolish consistency, as NixOS will no longer match many googable instructions or tools.

I don't think that is a very important issue. If you've installed NixOS and configured a server suitable for running a database server, then surely you're capable of managing the intellectual process of replacing `/var/lib/mysql` with `/var/db/mysql` in your mind while reading a tutorial intended for some other distro. Personally, I would much rather have consistency among installed packages on my NixOS machine, i.e. I certainly don't want different database engines to place their files in entirely different locations because upstreams thinks that's best.
