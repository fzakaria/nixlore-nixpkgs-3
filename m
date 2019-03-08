From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Fri, 08 Mar 2019 14:59:15 +0000
Message-ID: <56447.c470956951@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-470956951
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I don't know for sure. There were only two evaluations for 19.03 so far: https://hydra.nixos.org/job/nixos/release-19.03/nixpkgs.python27Packages.sqlalchemy_migrate.x86_64-linux
There were more evaluations for master ("trunk" on Hydra) so that's why I checked there.

> Last successful build 2018-10-13 17:57:56 This build 2018-10-18 14:29:23
> It is broken since almost 5 months and not really a "random fail", right?

I think this really means "Previous successful build". You can find this build in the list of trunk evaluations:
https://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.sqlalchemy_migrate.x86_64-linux/all
