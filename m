From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.6.5.8 -> 0.7.0-rc2
Date: Sun, 25 Dec 2016 23:10:47 +0000
Message-ID: <21359.c269141152@nixpkgs.nixlore.dev>
In-Reply-To: <21359@nixpkgs.nixlore.dev>
References: <21359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21359#issuecomment-269141152
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against merging this as is as ZFS is a fairly critical system piece and I'm not sure we want something with -rc suffix and "not recommended for production" here. On the other hand I fully support adding it as `zfs-unstable`, `zfs-rc` or something similar and advertising it for those who feel lucky and need it to run on the latest kernels. What do you think?
