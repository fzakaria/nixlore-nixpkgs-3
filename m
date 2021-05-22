From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Sat, 22 May 2021 21:08:03 +0000
Message-ID: <68884.c846463751@nixpkgs.nixlore.dev>
In-Reply-To: <68884@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#issuecomment-846463751
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, without this option is just goes to `/var/lib/unifi`

Love to see this merged as well, but I'm undecided whether the elimination of `dataDir` is good. 
It is more explicit and many services define such an option, thus, we would break the convention here.
Not to mention the needed migration as well.
