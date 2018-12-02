From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Backport #50281
Date: Sun, 02 Dec 2018 00:30:57 +0000
Message-ID: <51354.c443470436@nixpkgs.nixlore.dev>
In-Reply-To: <51354@nixpkgs.nixlore.dev>
References: <51354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51354#issuecomment-443470436
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope this is the correct branch.

Since that change was delivered to master, this should go to `release-18.09`.
(at least I think so)

Also, please use `git cherry-pick -xe`
> https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches
