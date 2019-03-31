From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 0.8.0-rc3 -> 2019-03-29
Date: Sun, 31 Mar 2019 00:25:59 +0000
Message-ID: <58553.c478300929@nixpkgs.nixlore.dev>
In-Reply-To: <58553@nixpkgs.nixlore.dev>
References: <58553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58553#issuecomment-478300929
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was interested. The trim patch was merged to master, was it not? Could we not just point to master instead of hosting patches?

@grahamc I do like being on a release candidate, but once 0.8 is released, zfsUnstable will have nowhere to point but master, right? It is a little odd to me that zfsUnstable currently points to a version that's over two months old; I think monthly updates would be considered normal for the unstable moniker.
